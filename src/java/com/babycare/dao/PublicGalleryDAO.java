package com.babycare.dao;

import com.babycare.model.PublicGalleryPhoto;
import com.babycare.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/** DAO for the separate website public_gallery table only. */
public class PublicGalleryDAO {

    /** Adds an image as hidden/unpublished by default and returns its new ID. */
    public int insert(String imagePath, String title, String caption) throws SQLException {
        String sql = "INSERT INTO public_gallery (image_path, title, caption, is_published) VALUES (?, ?, ?, 0)";
        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, imagePath);
            ps.setString(2, title);
            ps.setString(3, caption);
            if (ps.executeUpdate() != 1) return -1;
            try (ResultSet keys = ps.getGeneratedKeys()) {
                return keys.next() ? keys.getInt(1) : -1;
            }
        }
    }

    /** Returns all public-gallery records for Admin management, newest first. */
    public List<PublicGalleryPhoto> findAll() throws SQLException {
        String sql = "SELECT public_gallery_id, image_path, title, caption, is_published, uploaded_at, updated_at "
                   + "FROM public_gallery ORDER BY uploaded_at DESC, public_gallery_id DESC";
        return fetch(sql);
    }

    /** Returns only published records for the visitor-facing website gallery. */
    public List<PublicGalleryPhoto> findPublished() throws SQLException {
        String sql = "SELECT public_gallery_id, image_path, title, caption, is_published, uploaded_at, updated_at "
                   + "FROM public_gallery WHERE is_published = 1 ORDER BY uploaded_at DESC, public_gallery_id DESC";
        return fetch(sql);
    }

    private List<PublicGalleryPhoto> fetch(String sql) throws SQLException {
        List<PublicGalleryPhoto> list = new ArrayList<PublicGalleryPhoto>();
        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                PublicGalleryPhoto photo = new PublicGalleryPhoto();
                photo.setPublicGalleryId(rs.getInt("public_gallery_id"));
                photo.setImagePath(rs.getString("image_path"));
                photo.setTitle(rs.getString("title"));
                photo.setCaption(rs.getString("caption"));
                photo.setPublished(rs.getBoolean("is_published"));
                photo.setUploadedAt(rs.getTimestamp("uploaded_at"));
                photo.setUpdatedAt(rs.getTimestamp("updated_at"));
                list.add(photo);
            }
        }
        return list;
    }

    /** Updates a record's title and caption. */
    public boolean updateDetails(int id, String title, String caption) throws SQLException {
        String sql = "UPDATE public_gallery SET title = ?, caption = ? WHERE public_gallery_id = ?";
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, title);
            ps.setString(2, caption);
            ps.setInt(3, id);
            return ps.executeUpdate() == 1;
        }
    }

    /** Changes public visibility. */
    public boolean setPublished(int id, boolean published) throws SQLException {
        String sql = "UPDATE public_gallery SET is_published = ? WHERE public_gallery_id = ?";
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setBoolean(1, published);
            ps.setInt(2, id);
            return ps.executeUpdate() == 1;
        }
    }

    /** Retrieves one public-gallery record by ID for safe image-file cleanup. */
    public PublicGalleryPhoto findById(int id) throws SQLException {
        String sql = "SELECT public_gallery_id, image_path, title, caption, is_published, uploaded_at, updated_at "
                   + "FROM public_gallery WHERE public_gallery_id = ?";
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                PublicGalleryPhoto photo = new PublicGalleryPhoto();
                photo.setPublicGalleryId(rs.getInt("public_gallery_id"));
                photo.setImagePath(rs.getString("image_path"));
                photo.setTitle(rs.getString("title"));
                photo.setCaption(rs.getString("caption"));
                photo.setPublished(rs.getBoolean("is_published"));
                photo.setUploadedAt(rs.getTimestamp("uploaded_at"));
                photo.setUpdatedAt(rs.getTimestamp("updated_at"));
                return photo;
            }
        }
    }

    /** Deletes a database record; physical image-file cleanup will be handled by the controller. */
    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM public_gallery WHERE public_gallery_id = ?";
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }
}
