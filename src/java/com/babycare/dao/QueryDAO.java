package com.babycare.dao;

import com.babycare.model.Query;
import com.babycare.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QueryDAO {

    private static final String JOIN =
        "SELECT q.*, CONCAT(u.first_name,' ',u.last_name) AS user_name FROM Query q "
      + "JOIN User_Detail u ON q.user_id=u.user_id ";

    private Query map(ResultSet rs) throws SQLException {
        Query q = new Query();
        q.setQueryId(rs.getString("query_id"));
        q.setUserId(rs.getString("user_id"));
        q.setEmail(rs.getString("email"));
        q.setContact(rs.getString("contact"));
        q.setSubject(rs.getString("subject"));
        q.setMessage(rs.getString("message"));
        Date d = rs.getDate("q_date");
        q.setQueryDate(d == null ? null : d.toLocalDate());
        q.setResponse(rs.getString("response"));
        q.setAttachment(rs.getString("attachment"));
        q.setUserName(rs.getString("user_name"));
        return q;
    }

    private List<Query> list(String sql, Object... a) throws SQLException {
        List<Query> out = new ArrayList<>();
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < a.length; i++) ps.setObject(i + 1, a[i]);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) out.add(map(rs)); }
        }
        return out;
    }

    public List<Query> findByUser(String uid) throws SQLException {
        return list(JOIN + "WHERE q.user_id=? ORDER BY q.q_date DESC, q.query_id DESC", uid);
    }

    /** Admin view: filter = null | "pending" | "answered". */
    public List<Query> findAll(String filter) throws SQLException {
        if ("pending".equals(filter))
            return list(JOIN + "WHERE q.response IS NULL OR q.response='' ORDER BY q.q_date DESC");
        if ("answered".equals(filter))
            return list(JOIN + "WHERE q.response IS NOT NULL AND q.response<>'' "
                      + "ORDER BY q.q_date DESC");
        return list(JOIN + "ORDER BY q.q_date DESC, q.query_id DESC");
    }

    public Query findById(String queryId) throws SQLException {
        List<Query> r = list(JOIN + "WHERE q.query_id=?", queryId);
        return r.isEmpty() ? null : r.get(0);
    }

    public Query findOwned(String queryId, String uid) throws SQLException {
        List<Query> r = list(JOIN + "WHERE q.query_id=? AND q.user_id=?", queryId, uid);
        return r.isEmpty() ? null : r.get(0);
    }

    public int insert(Query q) throws SQLException {
        String sql = "INSERT INTO Query (query_id,user_id,email,contact,subject,message,q_date,"
                   + "response,attachment) VALUES (?,?,?,?,?,?,?,NULL,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, q.getQueryId());
            ps.setString(2, q.getUserId());
            ps.setString(3, q.getEmail());
            ps.setString(4, q.getContact());
            ps.setString(5, q.getSubject());
            ps.setString(6, q.getMessage());
            ps.setDate(7, Date.valueOf(q.getQueryDate()));
            ps.setString(8, q.getAttachment());
            return ps.executeUpdate();
        }
    }

    /** Admin saves the response. */
    public int respond(String queryId, String response) throws SQLException {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(
                     "UPDATE Query SET response=? WHERE query_id=?")) {
            ps.setString(1, response);
            ps.setString(2, queryId);
            return ps.executeUpdate();
        }
    }

    /** User deletes only their own query. */
    public int delete(String queryId, String uid) throws SQLException {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(
                     "DELETE FROM Query WHERE query_id=? AND user_id=?")) {
            ps.setString(1, queryId);
            ps.setString(2, uid);
            return ps.executeUpdate();
        }
    }

    /** Admin permanently deletes a query by its ID. */
    public int deleteAdmin(String queryId) throws SQLException {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(
                     "DELETE FROM Query WHERE query_id=?")) {
            ps.setString(1, queryId);
            return ps.executeUpdate();
        }
    }

    public int countByUser(String uid) throws SQLException {
        return scalar("SELECT COUNT(*) FROM Query WHERE user_id=?", uid);
    }

    public int countAll() throws SQLException {
        return scalar("SELECT COUNT(*) FROM Query");
    }

    public int countPending() throws SQLException {
        return scalar("SELECT COUNT(*) FROM Query WHERE response IS NULL OR response=''");
    }

    private int scalar(String sql, Object... a) throws SQLException {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < a.length; i++) ps.setObject(i + 1, a[i]);
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? rs.getInt(1) : 0; }
        }
    }
}
