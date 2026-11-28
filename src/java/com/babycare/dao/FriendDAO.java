package com.babycare.dao;

import com.babycare.model.Friend;
import com.babycare.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FriendDAO {

    private static final String JOIN =
        "SELECT f.*, c.first_name AS child_name FROM Friend f "
      + "JOIN Childinfo c ON f.child_id=c.child_id ";

    private Friend map(ResultSet rs) throws SQLException {
        Friend f = new Friend();
        f.setFriendId(rs.getString("friend_id"));
        f.setChildId(rs.getString("child_id"));
        f.setFriendName(rs.getString("friend_name"));
        f.setAddress(rs.getString("address"));
        f.setGender(rs.getString("gender"));
        f.setPhoneNo(rs.getString("phone_no"));
        f.setChildName(rs.getString("child_name"));
        return f;
    }

    private List<Friend> list(String sql, Object... a) throws SQLException {
        List<Friend> out = new ArrayList<>();
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < a.length; i++) ps.setObject(i + 1, a[i]);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) out.add(map(rs)); }
        }
        return out;
    }

    public List<Friend> findByChild(String childId) throws SQLException {
        return list(JOIN + "WHERE f.child_id=? ORDER BY f.friend_name", childId);
    }

    public List<Friend> findByUser(String uid) throws SQLException {
        return list(JOIN + "WHERE c.user_id=? ORDER BY f.friend_name", uid);
    }

    /** Module 18 - master search. */
    public List<Friend> searchByUser(String uid, String key) throws SQLException {
        String k = "%" + key + "%";
        return list(JOIN + "WHERE c.user_id=? AND (f.friend_name LIKE ? OR f.address LIKE ? "
                  + "OR f.phone_no LIKE ? OR c.first_name LIKE ?) ORDER BY f.friend_name",
                  uid, k, k, k, k);
    }

    public Friend findOwned(String friendId, String uid) throws SQLException {
        List<Friend> r = list(JOIN + "WHERE f.friend_id=? AND c.user_id=?", friendId, uid);
        return r.isEmpty() ? null : r.get(0);
    }

    /** Module 17 - add friend. */
    public int insert(Friend f) throws SQLException {
        String sql = "INSERT INTO Friend (friend_id,child_id,friend_name,address,gender,phone_no) "
                   + "VALUES (?,?,?,?,?,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, f.getFriendId());
            ps.setString(2, f.getChildId());
            ps.setString(3, f.getFriendName());
            ps.setString(4, f.getAddress());
            ps.setString(5, f.getGender());
            ps.setString(6, f.getPhoneNo());
            return ps.executeUpdate();
        }
    }

    /** Module 17 - update friend. */
    public int update(Friend f, String uid) throws SQLException {
        String sql = "UPDATE Friend f JOIN Childinfo c ON f.child_id=c.child_id "
                   + "SET f.friend_name=?,f.address=?,f.gender=?,f.phone_no=? "
                   + "WHERE f.friend_id=? AND c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, f.getFriendName());
            ps.setString(2, f.getAddress());
            ps.setString(3, f.getGender());
            ps.setString(4, f.getPhoneNo());
            ps.setString(5, f.getFriendId());
            ps.setString(6, uid);
            return ps.executeUpdate();
        }
    }

    /** Module 14 - remove friend record. */
    public int delete(String friendId, String uid) throws SQLException {
        String sql = "DELETE f FROM Friend f JOIN Childinfo c ON f.child_id=c.child_id "
                   + "WHERE f.friend_id=? AND c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, friendId);
            ps.setString(2, uid);
            return ps.executeUpdate();
        }
    }

    public int countByUser(String uid) throws SQLException {
        String sql = "SELECT COUNT(*) FROM Friend f "
                   + "JOIN Childinfo c ON f.child_id=c.child_id WHERE c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, uid);
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? rs.getInt(1) : 0; }
        }
    }
}