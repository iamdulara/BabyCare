package com.babycare.dao;

import com.babycare.model.User;
import com.babycare.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    private User map(ResultSet rs) throws SQLException {
        User u = new User();
        u.setUserId(rs.getString("user_id"));
        u.setFirstName(rs.getString("first_name"));
        u.setLastName(rs.getString("last_name"));
        u.setEmail(rs.getString("email"));
        u.setPassword(rs.getString("password"));
        u.setGender(rs.getString("gender"));
        u.setMobile(rs.getString("mobile"));
        u.setDob(rs.getDate("dob").toLocalDate());
        u.setUsertype(rs.getString("usertype"));
        return u;
    }

    public boolean emailExists(String email) throws SQLException {
        String sql = "SELECT 1 FROM User_Detail WHERE email = ?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) { return rs.next(); }
        }
    }

    public int insert(User u) throws SQLException {
        String sql = "INSERT INTO User_Detail (user_id,first_name,last_name,email,password,"
                   + "gender,mobile,dob,usertype) VALUES (?,?,?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, u.getUserId());
            ps.setString(2, u.getFirstName());
            ps.setString(3, u.getLastName());
            ps.setString(4, u.getEmail());
            ps.setString(5, u.getPassword());
            ps.setString(6, u.getGender());
            ps.setString(7, u.getMobile());
            ps.setDate(8, Date.valueOf(u.getDob()));
            ps.setString(9, u.getUsertype());
            return ps.executeUpdate();
        }
    }

    public User findByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM User_Detail WHERE email = ?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? map(rs) : null; }
        }
    }

    public User findById(String userId) throws SQLException {
        String sql = "SELECT * FROM User_Detail WHERE user_id = ?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? map(rs) : null; }
        }
    }

    public int updatePassword(String userId, String newHash) throws SQLException {
        String sql = "UPDATE User_Detail SET password = ? WHERE user_id = ?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, newHash);
            ps.setString(2, userId);
            return ps.executeUpdate();
        }
    }

    /** Module 16 - personal information update (email is login id, not changed). */
    public int updateProfile(User u) throws SQLException {
        String sql = "UPDATE User_Detail SET first_name=?,last_name=?,gender=?,mobile=?,dob=? "
                   + "WHERE user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, u.getFirstName());
            ps.setString(2, u.getLastName());
            ps.setString(3, u.getGender());
            ps.setString(4, u.getMobile());
            ps.setDate(5, Date.valueOf(u.getDob()));
            ps.setString(6, u.getUserId());
            return ps.executeUpdate();
        }
    }

    /** Module 13/18 - admin search on users. */
    public List<User> search(String key) throws SQLException {
        String k = "%" + (key == null ? "" : key) + "%";
        String sql = "SELECT * FROM User_Detail WHERE first_name LIKE ? OR last_name LIKE ? "
                   + "OR email LIKE ? OR mobile LIKE ? OR user_id LIKE ? ORDER BY first_name";
        List<User> out = new ArrayList<>();
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 1; i <= 5; i++) ps.setString(i, k);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) out.add(map(rs)); }
        }
        return out;
    }

    /** Returns user records for administrator listing with password values omitted. */
    public List<User> findAllSafe() throws SQLException {
        String sql = "SELECT user_id,first_name,last_name,email,gender,mobile,dob,usertype "
                   + "FROM User_Detail WHERE usertype = 'Parent' ORDER BY first_name,last_name";
        List<User> out = new ArrayList<>();
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = new User();
                u.setUserId(rs.getString("user_id"));
                u.setFirstName(rs.getString("first_name"));
                u.setLastName(rs.getString("last_name"));
                u.setEmail(rs.getString("email"));
                u.setGender(rs.getString("gender"));
                u.setMobile(rs.getString("mobile"));
                java.sql.Date dob = rs.getDate("dob");
                u.setDob(dob == null ? null : dob.toLocalDate());
                u.setUsertype(rs.getString("usertype"));
                out.add(u);
            }
        }
        return out;
    }

    public int countAll() throws SQLException {
        try (Connection c = DBConnection.get();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM User_Detail WHERE usertype = 'Parent'")) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }
}