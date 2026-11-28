package com.babycare.dao;

import com.babycare.model.Event;
import com.babycare.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {

    private static final String JOIN =
        "SELECT e.*, c.first_name AS child_name FROM Event e "
      + "JOIN Childinfo c ON e.child_id=c.child_id ";

    private Event map(ResultSet rs) throws SQLException {
        Event e = new Event();
        e.setEventId(rs.getString("event_id"));
        e.setChildId(rs.getString("child_id"));
        e.setEventName(rs.getString("event_name"));
        e.setEventType(rs.getString("event_type"));
        e.setEventPlace(rs.getString("event_place"));
        e.setNoOfGuest(rs.getInt("no_of_guest"));
        e.setEventOrganizer(rs.getString("event_organizer"));
        e.setChildName(rs.getString("child_name"));
        return e;
    }

    private List<Event> list(String sql, Object... a) throws SQLException {
        List<Event> out = new ArrayList<>();
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < a.length; i++) ps.setObject(i + 1, a[i]);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) out.add(map(rs)); }
        }
        return out;
    }

    public List<Event> findByChild(String childId) throws SQLException {
        return list(JOIN + "WHERE e.child_id=? ORDER BY e.event_name", childId);
    }

    public List<Event> findByUser(String uid) throws SQLException {
        return list(JOIN + "WHERE c.user_id=? ORDER BY e.event_name", uid);
    }

    /** Module 18 - master search. */
    public List<Event> searchByUser(String uid, String key) throws SQLException {
        String k = "%" + key + "%";
        return list(JOIN + "WHERE c.user_id=? AND (e.event_name LIKE ? OR e.event_type LIKE ? "
                  + "OR e.event_place LIKE ? OR e.event_organizer LIKE ? OR c.first_name LIKE ?) "
                  + "ORDER BY e.event_name", uid, k, k, k, k, k);
    }

    public Event findOwned(String eventId, String uid) throws SQLException {
        List<Event> r = list(JOIN + "WHERE e.event_id=? AND c.user_id=?", eventId, uid);
        return r.isEmpty() ? null : r.get(0);
    }

    /** Module 9 - add event. */
    public int insert(Event e) throws SQLException {
        String sql = "INSERT INTO Event (event_id,child_id,event_name,event_type,event_place,"
                   + "no_of_guest,event_organizer) VALUES (?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, e.getEventId());
            ps.setString(2, e.getChildId());
            ps.setString(3, e.getEventName());
            ps.setString(4, e.getEventType());
            ps.setString(5, e.getEventPlace());
            ps.setInt(6, e.getNoOfGuest());
            ps.setString(7, e.getEventOrganizer());
            return ps.executeUpdate();
        }
    }

    public int update(Event e, String uid) throws SQLException {
        String sql = "UPDATE Event e JOIN Childinfo c ON e.child_id=c.child_id "
                   + "SET e.event_name=?,e.event_type=?,e.event_place=?,e.no_of_guest=?,"
                   + "e.event_organizer=? WHERE e.event_id=? AND c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, e.getEventName());
            ps.setString(2, e.getEventType());
            ps.setString(3, e.getEventPlace());
            ps.setInt(4, e.getNoOfGuest());
            ps.setString(5, e.getEventOrganizer());
            ps.setString(6, e.getEventId());
            ps.setString(7, uid);
            return ps.executeUpdate();
        }
    }

    /** Module 14 - remove past event details. */
    public int delete(String eventId, String uid) throws SQLException {
        String sql = "DELETE e FROM Event e JOIN Childinfo c ON e.child_id=c.child_id "
                   + "WHERE e.event_id=? AND c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, eventId);
            ps.setString(2, uid);
            return ps.executeUpdate();
        }
    }

    public int countByUser(String uid) throws SQLException {
        String sql = "SELECT COUNT(*) FROM Event e "
                   + "JOIN Childinfo c ON e.child_id=c.child_id WHERE c.user_id=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, uid);
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? rs.getInt(1) : 0; }
        }
    }
}