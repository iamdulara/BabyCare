package com.babycare.dao;

import com.babycare.model.GalleryPhoto;
import com.babycare.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** DAO for a parent's private child photo gallery. */
public class GalleryDAO {

    /** Insert only if the selected, active child belongs to the requesting user. */
    public boolean insert(GalleryPhoto photo) throws SQLException {
        if (photo == null || photo.getChildId() == null
                || photo.getUserId() == null || photo.getImagePath() == null) {
            return false;
        }

        String sql = "INSERT INTO child_gallery (child_id, user_id, image_path, caption) "
                + "SELECT c.child_id, c.user_id, ?, ? FROM Childinfo c "
                + "WHERE c.child_id = ? AND c.user_id = ? AND c.is_deleted = 0";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, photo.getImagePath());
            ps.setString(2, photo.getCaption() == null ? "" : photo.getCaption());
            ps.setString(3, photo.getChildId());
            ps.setString(4, photo.getUserId());
            return ps.executeUpdate() == 1;
        }
    }

    /** List active-child photos belonging to the user. */
    public List<GalleryPhoto> findByUser(String userId) throws SQLException {
        List<GalleryPhoto> list = new ArrayList<>();
        if (userId == null || userId.trim().isEmpty()) return list;

        String sql = "SELECT g.gallery_id, g.child_id, g.user_id, g.image_path, "
                + "g.caption, g.uploaded_at FROM child_gallery g "
                + "INNER JOIN Childinfo c ON c.child_id = g.child_id "
                + "WHERE g.user_id = ? AND c.user_id = ? AND c.is_deleted = 0 "
                + "ORDER BY g.uploaded_at DESC";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.setString(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapPhoto(rs));
            }
        }
        return list;
    }

    /** List photos for one active child owned by the user. */
    public List<GalleryPhoto> findByChild(String childId, String userId) throws SQLException {
        List<GalleryPhoto> list = new ArrayList<>();
        if (childId == null || userId == null) return list;

        String sql = "SELECT g.gallery_id, g.child_id, g.user_id, g.image_path, "
                + "g.caption, g.uploaded_at FROM child_gallery g "
                + "INNER JOIN Childinfo c ON c.child_id = g.child_id "
                + "WHERE g.child_id = ? AND g.user_id = ? "
                + "AND c.user_id = ? AND c.is_deleted = 0 "
                + "ORDER BY g.uploaded_at DESC";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, childId);
            ps.setString(2, userId);
            ps.setString(3, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapPhoto(rs));
            }
        }
        return list;
    }

    /** Update a caption only for a gallery record and active child owned by the user. */
    public boolean updateCaption(int galleryId, String userId, String caption) throws SQLException {
        if (userId == null || caption == null || caption.length() > 255) return false;

        String sql = "UPDATE child_gallery g INNER JOIN Childinfo c "
                + "ON c.child_id = g.child_id SET g.caption = ? "
                + "WHERE g.gallery_id = ? AND g.user_id = ? "
                + "AND c.user_id = ? AND c.is_deleted = 0";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, caption);
            ps.setInt(2, galleryId);
            ps.setString(3, userId);
            ps.setString(4, userId);
            return ps.executeUpdate() == 1;
        }
    }

    /** Delete a gallery record only for its owner and active child. */
    public boolean delete(int galleryId, String userId) throws SQLException {
        if (userId == null) return false;

        String sql = "DELETE g FROM child_gallery g INNER JOIN Childinfo c "
                + "ON c.child_id = g.child_id WHERE g.gallery_id = ? "
                + "AND g.user_id = ? AND c.user_id = ? AND c.is_deleted = 0";

        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, galleryId);
            ps.setString(2, userId);
            ps.setString(3, userId);
            return ps.executeUpdate() == 1;
        }
    }

    private GalleryPhoto mapPhoto(ResultSet rs) throws SQLException {
        GalleryPhoto photo = new GalleryPhoto();
        photo.setGalleryId(rs.getInt("gallery_id"));
        photo.setChildId(rs.getString("child_id"));
        photo.setUserId(rs.getString("user_id"));
        photo.setImagePath(rs.getString("image_path"));
        photo.setCaption(rs.getString("caption"));
        photo.setUploadedAt(rs.getTimestamp("uploaded_at"));
        return photo;
    }
}
