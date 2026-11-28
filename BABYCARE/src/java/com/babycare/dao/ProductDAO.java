package com.babycare.dao;

import com.babycare.model.Product;
import com.babycare.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** Module 10 - Food_Prod (old project never used this table at all). */
public class ProductDAO {

    private Product map(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setProductId(rs.getString("product_id"));
        p.setName(rs.getString("name"));
        p.setType(rs.getString("type"));
        p.setBrand(rs.getString("brand"));
        p.setQuantity(rs.getInt("quantity"));
        p.setDetails(rs.getString("details"));
        return p;
    }

    private List<Product> list(String sql, Object... a) throws SQLException {
        List<Product> out = new ArrayList<>();
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < a.length; i++) ps.setObject(i + 1, a[i]);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) out.add(map(rs)); }
        }
        return out;
    }

    public List<Product> findAll() throws SQLException {
        return list("SELECT * FROM Food_Prod ORDER BY type, name");
    }

    /** Module 10 + 18 - search. */
    public List<Product> search(String key) throws SQLException {
        String k = "%" + (key == null ? "" : key) + "%";
        return list("SELECT * FROM Food_Prod WHERE name LIKE ? OR type LIKE ? OR brand LIKE ? "
                  + "OR details LIKE ? OR product_id LIKE ? ORDER BY type, name", k, k, k, k, k);
    }

    public Product findById(String id) throws SQLException {
        List<Product> r = list("SELECT * FROM Food_Prod WHERE product_id=?", id);
        return r.isEmpty() ? null : r.get(0);
    }

    public int insert(Product p) throws SQLException {
        String sql = "INSERT INTO Food_Prod (product_id,name,type,brand,quantity,details) "
                   + "VALUES (?,?,?,?,?,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getProductId());
            ps.setString(2, p.getName());
            ps.setString(3, p.getType());
            ps.setString(4, p.getBrand());
            ps.setInt(5, p.getQuantity());
            ps.setString(6, p.getDetails());
            return ps.executeUpdate();
        }
    }

    public int update(Product p) throws SQLException {
        String sql = "UPDATE Food_Prod SET name=?,type=?,brand=?,quantity=?,details=? "
                   + "WHERE product_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getType());
            ps.setString(3, p.getBrand());
            ps.setInt(4, p.getQuantity());
            ps.setString(5, p.getDetails());
            ps.setString(6, p.getProductId());
            return ps.executeUpdate();
        }
    }

    public int delete(String id) throws SQLException {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(
                     "DELETE FROM Food_Prod WHERE product_id=?")) {
            ps.setString(1, id);
            return ps.executeUpdate();
        }
    }

    public int countAll() throws SQLException {
        try (Connection c = DBConnection.get();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM Food_Prod")) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }
}