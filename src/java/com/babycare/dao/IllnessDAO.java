package com.babycare.dao;

import com.babycare.model.Illness;
import com.babycare.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class IllnessDAO {

    private static final String JOIN =
        "SELECT i.*, c.first_name AS child_name FROM Illness_rec i "
      + "JOIN Childinfo c ON i.child_id = c.child_id ";

    private Illness map(ResultSet rs) throws SQLException {
        Illness i = new Illness();
        i.setAppointmentId(rs.getString("appointment_id"));
        i.setChildId(rs.getString("child_id"));
        i.setIllnessName(rs.getString("illness_name"));
        i.setDoctorName(rs.getString("doctor_name"));
        i.setHospitalName(rs.getString("hospital_name"));
        i.setIllnessDate(rs.getDate("illness_date").toLocalDate());
        i.setTreatmentDate(rs.getDate("treatment_date").toLocalDate());
        i.setTreatmentPlace(rs.getString("treatment_place"));
        i.setChildName(rs.getString("child_name"));
        return i;
    }

    private List<Illness> list(String sql, Object... a) throws SQLException {
        List<Illness> out = new ArrayList<>();
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < a.length; i++) ps.setObject(i + 1, a[i]);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) out.add(map(rs)); }
        }
        return out;
    }

    /** Module 12 - full history of one child. */
    public List<Illness> findByChild(String childId) throws SQLException {
        return list(JOIN + "WHERE i.child_id=? ORDER BY i.illness_date DESC", childId);
    }

    /** Module 12 - all records of a parent. */
    public List<Illness> findByUser(String userId) throws SQLException {
        return list(JOIN + "WHERE c.user_id=? ORDER BY i.illness_date DESC", userId);
    }

    /** Module 12 (Admin). */
    public List<Illness> findAll() throws SQLException {
        return list(JOIN + "ORDER BY i.illness_date DESC");
    }

    /** Module 18 - master search. */
    public List<Illness> searchByUser(String userId, String key) throws SQLException {
        String k = "%" + key + "%";
        return list(JOIN + "WHERE c.user_id=? AND (i.illness_name LIKE ? OR i.doctor_name LIKE ? "
                  + "OR i.hospital_name LIKE ? OR i.treatment_place LIKE ? OR c.first_name LIKE ?) "
                  + "ORDER BY i.illness_date DESC", userId, k, k, k, k, k);
    }

    public Illness findOwned(String appointmentId, String userId) throws SQLException {
        List<Illness> r = list(JOIN + "WHERE i.appointment_id=? AND c.user_id=?",
                               appointmentId, userId);
        return r.isEmpty() ? null : r.get(0);
    }

    /** Module 8 - add new illness record. */
    public int insert(Illness i) throws SQLException {
        String sql = "INSERT INTO Illness_rec (appointment_id,child_id,illness_name,doctor_name,"
                   + "hospital_name,illness_date,treatment_date,treatment_place) "
                   + "VALUES (?,?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, i.getAppointmentId());
            ps.setString(2, i.getChildId());
            ps.setString(3, i.getIllnessName());
            ps.setString(4, i.getDoctorName());
            ps.setString(5, i.getHospitalName());
            ps.setDate(6, Date.valueOf(i.getIllnessDate()));
            ps.setDate(7, Date.valueOf(i.getTreatmentDate()));
            ps.setString(8, i.getTreatmentPlace());
            return ps.executeUpdate();
        }
    }

    public int update(Illness i, String userId) throws SQLException {
        String sql = "UPDATE Illness_rec i JOIN Childinfo c ON i.child_id=c.child_id "
                   + "SET i.illness_name=?,i.doctor_name=?,i.hospital_name=?,i.illness_date=?,"
                   + "i.treatment_date=?,i.treatment_place=? "
                   + "WHERE i.appointment_id=? AND c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, i.getIllnessName());
            ps.setString(2, i.getDoctorName());
            ps.setString(3, i.getHospitalName());
            ps.setDate(4, Date.valueOf(i.getIllnessDate()));
            ps.setDate(5, Date.valueOf(i.getTreatmentDate()));
            ps.setString(6, i.getTreatmentPlace());
            ps.setString(7, i.getAppointmentId());
            ps.setString(8, userId);
            return ps.executeUpdate();
        }
    }

    /** Module 14 - remove outdated illness record. */
    public int delete(String appointmentId, String userId) throws SQLException {
        String sql = "DELETE i FROM Illness_rec i JOIN Childinfo c ON i.child_id=c.child_id "
                   + "WHERE i.appointment_id=? AND c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, appointmentId);
            ps.setString(2, userId);
            return ps.executeUpdate();
        }
    }

    public int countByUser(String userId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM Illness_rec i "
                   + "JOIN Childinfo c ON i.child_id=c.child_id WHERE c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? rs.getInt(1) : 0; }
        }
    }
}