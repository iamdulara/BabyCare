
package com.babycare.dao;

import com.babycare.model.Child;
import com.babycare.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.Map;
import java.util.LinkedHashMap;

public class ChildDAO {

    private Child map(ResultSet rs) throws SQLException {
        Child c = new Child();

        c.setChildId(rs.getString("child_id"));
        c.setUserId(rs.getString("user_id"));
        c.setFirstName(rs.getString("first_name"));
        c.setFatherName(rs.getString("father_name"));
        c.setMotherName(rs.getString("mother_name"));
        c.setBirthPlace(rs.getString("birth_place"));
        c.setGender(rs.getString("gender"));
        c.setAddress(rs.getString("address"));
        c.setPhone(rs.getString("p_number"));
        c.setCountry(rs.getString("country"));
        c.setPhoto(rs.getString("photo"));

        Date dob = rs.getDate("dob");
        c.setDob(dob == null ? null : dob.toLocalDate());

        return c;
    }

    private List<Child> list(String sql, Object... params)
            throws SQLException {

        List<Child> result = new ArrayList<>();

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {

            for (int i = 0; i < params.length; i++) {
                ps.setObject(i + 1, params[i]);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    result.add(map(rs));
                }
            }
        }

        return result;
    }

    private static final String SELECT =
        "SELECT child_id,user_id,first_name,father_name,mother_name,"
      + "birth_place,gender,address,p_number,dob,country,photo "
      + "FROM Childinfo ";

    // Parent: active children only
    public List<Child> findByUser(String userId)
            throws SQLException {

        return list(
            SELECT + "WHERE user_id=? AND is_deleted=0 ORDER BY first_name",
            userId
        );
    }

    // Parent: search own active children
    public List<Child> search(String userId, String key)
            throws SQLException {

        String k = "%" + key + "%";

        return list(
            SELECT + "WHERE user_id=? AND is_deleted=0 "
            + "AND (first_name LIKE ? OR father_name LIKE ? "
            + "OR mother_name LIKE ?) ORDER BY first_name",
            userId, k, k, k
        );
    }

    // Compatibility with existing Parent search calls
    public List<Child> searchByUser(String userId, String key)
            throws SQLException {
        return search(userId, key);
    }

    // Admin: search active children with parent details
    public List<Child> findAll(String key) throws SQLException {

        String k = "%" + (key == null ? "" : key.trim()) + "%";

        String sql =
            "SELECT c.child_id,c.user_id,c.first_name,c.father_name,"
          + "c.mother_name,c.birth_place,c.gender,c.address,c.p_number,"
          + "c.dob,c.country,c.photo,"
          + "CONCAT(u.first_name,' ',u.last_name) AS parent_name,"
          + "u.email AS parent_email "
          + "FROM Childinfo c "
          + "LEFT JOIN User_Detail u ON c.user_id=u.user_id "
          + "WHERE c.is_deleted=0 "
          + "AND (c.first_name LIKE ? OR c.child_id LIKE ? "
          + "OR c.user_id LIKE ? OR u.first_name LIKE ? "
          + "OR u.last_name LIKE ? OR u.email LIKE ?) "
          + "ORDER BY c.first_name,c.child_id";

        List<Child> result = new ArrayList<>();

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {

            for (int i = 1; i <= 6; i++) {
                ps.setString(i, k);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Child c = map(rs);
                    c.setParentName(rs.getString("parent_name"));
                    c.setParentEmail(rs.getString("parent_email"));
                    result.add(c);
                }
            }
        }

        return result;
    }

    // Parent ownership check
    public Child findByIdAndUser(String childId, String userId)
            throws SQLException {

        List<Child> result = list(
            SELECT + "WHERE child_id=? AND user_id=? AND is_deleted=0",
            childId, userId
        );

        return result.isEmpty() ? null : result.get(0);
    }

    // Admin: find active child
    public Child findById(String childId) throws SQLException {

        List<Child> result = list(
            SELECT + "WHERE child_id=? AND is_deleted=0",
            childId
        );

        return result.isEmpty() ? null : result.get(0);
    }

    // Insert child
    public int insert(Child c) throws SQLException {

        String sql =
            "INSERT INTO Childinfo "
          + "(child_id,user_id,first_name,father_name,mother_name,"
          + "birth_place,gender,address,p_number,dob,country,photo) "
          + "VALUES (?,?,?,?,?,?,?,?,?,?,?,?)";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getChildId());
            ps.setString(2, c.getUserId());
            ps.setString(3, c.getFirstName());
            ps.setString(4, c.getFatherName());
            ps.setString(5, c.getMotherName());
            ps.setString(6, c.getBirthPlace());
            ps.setString(7, c.getGender());
            ps.setString(8, c.getAddress());
            ps.setString(9, c.getPhone());
            ps.setDate(10, Date.valueOf(c.getDob()));
            ps.setString(11, c.getCountry());
            ps.setString(12, c.getPhoto());

            return ps.executeUpdate();
        }
    }

    // Existing Parent update method retained
    public int update(Child c) throws SQLException {

        return updateAsParent(
            c, c.getUserId(), c.getUserId(), "Parent", "Child details updated."
        );
    }

    // Parent: update only own child
    public int updateAsParent(
            Child c, String userId, String actorId,
            String actorRole, String reason) throws SQLException {

        return updateWithHistory(
            c, userId, actorId, actorRole, reason, false
        );
    }

    // Admin: update any active child
    public int updateAsAdmin(
            Child c, String actorId, String reason) throws SQLException {

        return updateWithHistory(
            c, null, actorId, "Admin", reason, true
        );
    }

    private int updateWithHistory(
            Child c, String userId, String actorId,
            String actorRole, String reason, boolean admin)
            throws SQLException {

        if (reason == null || reason.trim().isEmpty()) {
            throw new SQLException("Edit reason is required.");
        }

        try (Connection con = DBConnection.get()) {

            con.setAutoCommit(false);

            try {
                String selectSql =
                    "SELECT * FROM Childinfo WHERE child_id=? "
                  + "AND is_deleted=0 "
                  + (admin ? "" : "AND user_id=? ")
                  + "FOR UPDATE";

                Child old;

                try (PreparedStatement ps =
                        con.prepareStatement(selectSql)) {

                    ps.setString(1, c.getChildId());

                    if (!admin) {
                        ps.setString(2, userId);
                    }

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            con.rollback();
                            return 0;
                        }
                        old = map(rs);
                    }
                }

                String updateSql =
                    "UPDATE Childinfo SET first_name=?,father_name=?,"
                  + "mother_name=?,birth_place=?,gender=?,address=?,"
                  + "p_number=?,dob=?,country=?,photo=? "
                  + "WHERE child_id=? AND is_deleted=0 "
                  + (admin ? "" : "AND user_id=?");

                int updated;

                try (PreparedStatement ps =
                        con.prepareStatement(updateSql)) {

                    ps.setString(1, c.getFirstName());
                    ps.setString(2, c.getFatherName());
                    ps.setString(3, c.getMotherName());
                    ps.setString(4, c.getBirthPlace());
                    ps.setString(5, c.getGender());
                    ps.setString(6, c.getAddress());
                    ps.setString(7, c.getPhone());
                    ps.setDate(8, Date.valueOf(c.getDob()));
                    ps.setString(9, c.getCountry());
                    ps.setString(10, c.getPhoto());
                    ps.setString(11, c.getChildId());

                    if (!admin) {
                        ps.setString(12, userId);
                    }

                    updated = ps.executeUpdate();
                }

                if (updated == 0) {
                    con.rollback();
                    return 0;
                }

                // Record only changed fields
                recordChange(con, c.getChildId(), "EDIT",
                    "first_name", old.getFirstName(), c.getFirstName(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "father_name", old.getFatherName(), c.getFatherName(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "mother_name", old.getMotherName(), c.getMotherName(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "birth_place", old.getBirthPlace(), c.getBirthPlace(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "gender", old.getGender(), c.getGender(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "address", old.getAddress(), c.getAddress(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "p_number", old.getPhone(), c.getPhone(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "dob", old.getDob(), c.getDob(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "country", old.getCountry(), c.getCountry(),
                    actorId, actorRole, reason);

                recordChange(con, c.getChildId(), "EDIT",
                    "photo", old.getPhoto(), c.getPhoto(),
                    actorId, actorRole, reason);

                con.commit();
                return updated;

            } catch (Exception ex) {
                con.rollback();

                if (ex instanceof SQLException) {
                    throw (SQLException) ex;
                }

                throw new SQLException("Child update failed.", ex);

            } finally {
                con.setAutoCommit(true);
            }
        }
    }

    private void recordChange(
            Connection con, String childId, String action,
            String field, Object oldValue, Object newValue,
            String actorId, String actorRole, String reason)
            throws SQLException {

        if (Objects.equals(oldValue, newValue)) {
            return;
        }

        String sql =
            "INSERT INTO child_history "
          + "(child_id,action_type,field_name,old_value,new_value,"
          + "actor_id,actor_role,reason) "
          + "VALUES (?,?,?,?,?,?,?,?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, childId);
            ps.setString(2, action);
            ps.setString(3, field);
            ps.setString(4, oldValue == null ? null : oldValue.toString());
            ps.setString(5, newValue == null ? null : newValue.toString());
            ps.setString(6, actorId);
            ps.setString(7, actorRole);
            ps.setString(8, reason.trim());

            ps.executeUpdate();
        }
    }

    // Admin: soft delete only; linked records remain safe
    public int softDelete(
            String childId, String adminId, String reason)
            throws SQLException {

        if (reason == null || reason.trim().isEmpty()) {
            throw new SQLException("Delete reason is required.");
        }

        try (Connection con = DBConnection.get()) {

            con.setAutoCommit(false);

            try {
                String sql =
                    "UPDATE Childinfo SET is_deleted=1,"
                  + "deleted_at=CURRENT_TIMESTAMP,deleted_by=?,"
                  + "delete_reason=? "
                  + "WHERE child_id=? AND is_deleted=0";

                int updated;

                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, adminId);
                    ps.setString(2, reason.trim());
                    ps.setString(3, childId);
                    updated = ps.executeUpdate();
                }

                if (updated == 0) {
                    con.rollback();
                    return 0;
                }

                try (PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO child_history "
                  + "(child_id,action_type,actor_id,actor_role,reason) "
                  + "VALUES (?,'DELETE',?,'Admin',?)")) {

                    ps.setString(1, childId);
                    ps.setString(2, adminId);
                    ps.setString(3, reason.trim());
                    ps.executeUpdate();
                }

                con.commit();
                return updated;

            } catch (Exception ex) {
                con.rollback();

                if (ex instanceof SQLException) {
                    throw (SQLException) ex;
                }

                throw new SQLException("Child deletion failed.", ex);

            } finally {
                con.setAutoCommit(true);
            }
        }
    }

    // Parent permanent delete is intentionally disabled
    @Deprecated
    public int delete(String childId, String userId)
            throws SQLException {
        throw new SQLException(
            "Parents are not permitted to delete child records."
        );
    }


    // Admin: complete history for any child (including deactivated children)
    public List<Map<String, Object>> findHistory(String childId)
            throws SQLException {

        String sql =
            "SELECT history_id,child_id,action_type,field_name,old_value,"
          + "new_value,actor_id,actor_role,reason,created_at "
          + "FROM child_history WHERE child_id=? "
          + "ORDER BY created_at DESC, history_id DESC";

        return readHistory(sql, childId);
    }

    // Parent: history only for their own active child
    public List<Map<String, Object>> findHistoryByUser(
            String childId, String userId) throws SQLException {

        String sql =
            "SELECT h.history_id,h.child_id,h.action_type,h.field_name,"
          + "h.old_value,h.new_value,h.actor_id,h.actor_role,h.reason,"
          + "h.created_at "
          + "FROM child_history h "
          + "INNER JOIN Childinfo c ON c.child_id=h.child_id "
          + "WHERE h.child_id=? AND c.user_id=? AND c.is_deleted=0 "
          + "ORDER BY h.created_at DESC,h.history_id DESC";

        return readHistory(sql, childId, userId);
    }

    private List<Map<String, Object>> readHistory(
            String sql, String... params) throws SQLException {

        List<Map<String, Object>> history = new ArrayList<>();

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {

            for (int i = 0; i < params.length; i++) {
                ps.setString(i + 1, params[i]);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new LinkedHashMap<>();

                    row.put("historyId", rs.getLong("history_id"));
                    row.put("childId", rs.getString("child_id"));
                    row.put("actionType", rs.getString("action_type"));
                    row.put("fieldName", rs.getString("field_name"));
                    row.put("oldValue", rs.getString("old_value"));
                    row.put("newValue", rs.getString("new_value"));
                    row.put("actorId", rs.getString("actor_id"));
                    row.put("actorRole", rs.getString("actor_role"));
                    row.put("reason", rs.getString("reason"));
                    row.put("createdAt", rs.getTimestamp("created_at"));

                    history.add(row);
                }
            }
        }

        return history;
    }

    public int countByUser(String userId) throws SQLException {

        String sql =
            "SELECT COUNT(*) FROM Childinfo "
          + "WHERE user_id=? AND is_deleted=0";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public int countAll() throws SQLException {

        String sql =
            "SELECT COUNT(*) FROM Childinfo WHERE is_deleted=0";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            return rs.next() ? rs.getInt(1) : 0;
        }
    }
}
