package com.gowtham.service.impl;

import java.io.InputStream;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.gowtham.beans.DemandBean;
import com.gowtham.beans.ProductBean;
import com.gowtham.service.ProductService;
import com.gowtham.utility.DBUtil;
import com.gowtham.utility.IDUtil;
import com.gowtham.utility.MailMessage;

public class ProductServiceImpl implements ProductService {

    @Override
    public String addProduct(String prodName, String prodType, String prodInfo,
                              double prodPrice, int prodQuantity, InputStream prodImage) {
        String prodId = IDUtil.generateId();
        // Default likeCount to 0 on new product
        ProductBean product = new ProductBean(prodId, prodName, prodType, prodInfo, prodPrice, prodQuantity, prodImage, 0);
        return addProduct(product);
    }

    @Override
    public String addProduct(ProductBean product) {
        String status = "Product Registration Failed!";
        if (product.getProdId() == null)
            product.setProdId(IDUtil.generateId());
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement("INSERT INTO product VALUES(?,?,?,?,?,?,?,?)");
            ps.setString(1, product.getProdId());
            ps.setString(2, product.getProdName());
            ps.setString(3, product.getProdType());
            ps.setString(4, product.getProdInfo());
            ps.setDouble(5, product.getProdPrice());
            ps.setInt(6, product.getProdQuantity());
            ps.setBlob(7, product.getProdImage());
            ps.setInt(8, product.getLikeCount()); // new column
            if (ps.executeUpdate() > 0)
                status = "Product Added Successfully with Product Id: " + product.getProdId();
        } catch (SQLException e) {
            status = "Error: " + e.getMessage();
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        return status;
    }

    @Override
    public String removeProduct(String prodId) {
        String status = "Product Removal Failed!";
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null, ps2 = null;
        try {
            ps = con.prepareStatement("DELETE FROM product WHERE pid=?");
            ps.setString(1, prodId);
            if (ps.executeUpdate() > 0) {
                status = "Product Removed Successfully!";
                ps2 = con.prepareStatement("DELETE FROM usercart WHERE prodid=?");
                ps2.setString(1, prodId);
                ps2.executeUpdate();
            }
        } catch (SQLException e) {
            status = "Error: " + e.getMessage();
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(ps2);
        return status;
    }

    @Override
    public String updateProduct(ProductBean prevProduct, ProductBean updatedProduct) {
        String status = "Product Updation Failed!";
        if (!prevProduct.getProdId().equals(updatedProduct.getProdId()))
            return "Both Products are Different, Updation Failed!";
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement(
                "UPDATE product SET pname=?,ptype=?,pinfo=?,pprice=?,pquantity=?,image=?,like_count=? WHERE pid=?");
            ps.setString(1, updatedProduct.getProdName());
            ps.setString(2, updatedProduct.getProdType());
            ps.setString(3, updatedProduct.getProdInfo());
            ps.setDouble(4, updatedProduct.getProdPrice());
            ps.setInt(5, updatedProduct.getProdQuantity());
            ps.setBlob(6, updatedProduct.getProdImage());
            ps.setInt(7, updatedProduct.getLikeCount());
            ps.setString(8, prevProduct.getProdId());
            if (ps.executeUpdate() > 0)
                status = "Product Updated Successfully!";
        } catch (SQLException e) {
            status = "Error: " + e.getMessage();
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        return status;
    }

    @Override
    public String updateProductPrice(String prodId, double updatedPrice) {
        String status = "Price Updation Failed!";
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement("UPDATE product SET pprice=? WHERE pid=?");
            ps.setDouble(1, updatedPrice);
            ps.setString(2, prodId);
            if (ps.executeUpdate() > 0)
                status = "Price Updated Successfully!";
        } catch (SQLException e) {
            status = "Error: " + e.getMessage();
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        return status;
    }

    @Override
    public List<ProductBean> getAllProducts() {
        List<ProductBean> products = new ArrayList<>();
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            ps = con.prepareStatement("SELECT * FROM product");
            rs = ps.executeQuery();
            while (rs.next()) {
                ProductBean product = new ProductBean();
                product.setProdId(rs.getString(1));
                product.setProdName(rs.getString(2));
                product.setProdType(rs.getString(3));
                product.setProdInfo(rs.getString(4));
                product.setProdPrice(rs.getDouble(5));
                product.setProdQuantity(rs.getInt(6));
                product.setProdImage(rs.getAsciiStream(7));
                product.setLikeCount(rs.getInt("like_count")); // added
                products.add(product);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(rs);
        return products;
    }

    @Override
    public List<ProductBean> getAllProductsByType(String type) {
        List<ProductBean> products = new ArrayList<>();
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            ps = con.prepareStatement("SELECT * FROM `mens-fashion`.product WHERE lower(ptype) LIKE ?");
            ps.setString(1, "%" + type.toLowerCase() + "%");
            rs = ps.executeQuery();
            while (rs.next()) {
                ProductBean product = new ProductBean();
                product.setProdId(rs.getString(1));
                product.setProdName(rs.getString(2));
                product.setProdType(rs.getString(3));
                product.setProdInfo(rs.getString(4));
                product.setProdPrice(rs.getDouble(5));
                product.setProdQuantity(rs.getInt(6));
                product.setProdImage(rs.getAsciiStream(7));
                product.setLikeCount(rs.getInt("like_count"));
                products.add(product);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(rs);
        return products;
    }

    @Override
    public List<ProductBean> searchAllProducts(String search) {
        List<ProductBean> products = new ArrayList<>();
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            String term = "%" + search.toLowerCase() + "%";
            ps = con.prepareStatement(
                "SELECT * FROM `mens-fashion`.product WHERE lower(ptype) LIKE ? OR lower(pname) LIKE ? OR lower(pinfo) LIKE ?");
            ps.setString(1, term);
            ps.setString(2, term);
            ps.setString(3, term);
            rs = ps.executeQuery();
            while (rs.next()) {
                ProductBean product = new ProductBean();
                product.setProdId(rs.getString(1));
                product.setProdName(rs.getString(2));
                product.setProdType(rs.getString(3));
                product.setProdInfo(rs.getString(4));
                product.setProdPrice(rs.getDouble(5));
                product.setProdQuantity(rs.getInt(6));
                product.setProdImage(rs.getAsciiStream(7));
                product.setLikeCount(rs.getInt("like_count"));
                products.add(product);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(rs);
        return products;
    }

    @Override
    public byte[] getImage(String prodId) {
        byte[] image = null;
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            ps = con.prepareStatement("SELECT image FROM product WHERE pid=?");
            ps.setString(1, prodId);
            rs = ps.executeQuery();
            if (rs.next())
                image = rs.getBytes("image");
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(rs);
        return image;
    }

    @Override
    public ProductBean getProductDetails(String prodId) {
        ProductBean product = null;
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            ps = con.prepareStatement("SELECT * FROM product WHERE pid=?");
            ps.setString(1, prodId);
            rs = ps.executeQuery();
            if (rs.next()) {
                product = new ProductBean();
                product.setProdId(rs.getString(1));
                product.setProdName(rs.getString(2));
                product.setProdType(rs.getString(3));
                product.setProdInfo(rs.getString(4));
                product.setProdPrice(rs.getDouble(5));
                product.setProdQuantity(rs.getInt(6));
                product.setProdImage(rs.getAsciiStream(7));
                product.setLikeCount(rs.getInt("like_count"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(rs);
        return product;
    }

    @Override
    public String updateProductWithoutImage(String prevProductId, ProductBean updatedProduct) {
        String status = "Product Updation Failed!";
        if (!prevProductId.equals(updatedProduct.getProdId()))
            return "Both Products are Different, Updation Failed!";
        int prevQuantity = getProductQuantity(prevProductId);
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement("UPDATE product SET pname=?,ptype=?,pinfo=?,pprice=?,pquantity=?,like_count=? WHERE pid=?");
            ps.setString(1, updatedProduct.getProdName());
            ps.setString(2, updatedProduct.getProdType());
            ps.setString(3, updatedProduct.getProdInfo());
            ps.setDouble(4, updatedProduct.getProdPrice());
            ps.setInt(5, updatedProduct.getProdQuantity());
            ps.setInt(6, updatedProduct.getLikeCount());
            ps.setString(7, prevProductId);
            int k = ps.executeUpdate();
            if ((k > 0) && (prevQuantity < updatedProduct.getProdQuantity())) {
                status = "Product Updated Successfully!";
                List<DemandBean> demandList = new DemandServiceImpl().haveDemanded(prevProductId);
                for (DemandBean demand : demandList) {
                    String userFName = new UserServiceImpl().getFName(demand.getUserName());
                    try {
                        MailMessage.productAvailableNow(demand.getUserName(), userFName, updatedProduct.getProdName(), prevProductId);
                    } catch (Exception e) {
                        System.out.println("Mail Sending Failed: " + e.getMessage());
                    }
                    boolean flag = new DemandServiceImpl().removeProduct(demand.getUserName(), prevProductId);
                    if (flag)
                        status += " And Mail Sent to waiting customers!";
                }
            } else if (k > 0) {
                status = "Product Updated Successfully!";
            } else {
                status = "Product Not available in the store!";
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        return status;
    }

    @Override
    public double getProductPrice(String prodId) {
        double price = 0;
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            ps = con.prepareStatement("SELECT pprice FROM product WHERE pid=?");
            ps.setString(1, prodId);
            rs = ps.executeQuery();
            if (rs.next()) {
                price = rs.getDouble("pprice");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(rs);
        return price;
    }

    @Override
    public boolean sellNProduct(String prodId, int n) {
        boolean flag = false;
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement("UPDATE product SET pquantity=(pquantity - ?) WHERE pid=?");
            ps.setInt(1, n);
            ps.setString(2, prodId);
            if (ps.executeUpdate() > 0)
                flag = true;
        } catch (SQLException e) {
            flag = false;
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        return flag;
    }

    @Override
    public int getProductQuantity(String prodId) {
        int quantity = 0;
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            ps = con.prepareStatement("SELECT pquantity FROM product WHERE pid=?");
            ps.setString(1, prodId);
            rs = ps.executeQuery();
            if (rs.next()) {
                quantity = rs.getInt("pquantity");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
        DBUtil.closeConnection(rs);
        return quantity;
    }

    @Override
    public void incrementLikeAndUpdatePrice(String prodId) {
        Connection con = DBUtil.provideConnection();
        PreparedStatement ps = null;
        try {
            ps = con.prepareStatement("UPDATE product SET like_count = like_count + 1 WHERE pid = ?");
            ps.setString(1, prodId);
            ps.executeUpdate();

            ProductBean product = getProductDetails(prodId);
            int likes = product.getLikeCount();
            int quantity = product.getProdQuantity();
            double currentPrice = product.getProdPrice();

            if (likes > 50 && quantity < 100) {
                double increasePercent = 0.10;
                if (quantity < 50) {
                    increasePercent += 0.10;
                }
                double newPrice = currentPrice * (1 + increasePercent);//2999
                updateProductPrice(prodId, newPrice);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBUtil.closeConnection(con);
        DBUtil.closeConnection(ps);
    }
}
