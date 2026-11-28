package com.babycare.model;

import java.sql.Timestamp;

/** Model for the website's public gallery (not Parent's private gallery). */
public class PublicGalleryPhoto {

    private int publicGalleryId;
    private String imagePath;
    private String title;
    private String caption;
    private boolean published;
    private Timestamp uploadedAt;
    private Timestamp updatedAt;

    public int getPublicGalleryId() { return publicGalleryId; }
    public void setPublicGalleryId(int publicGalleryId) { this.publicGalleryId = publicGalleryId; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getCaption() { return caption; }
    public void setCaption(String caption) { this.caption = caption; }

    public boolean isPublished() { return published; }
    public void setPublished(boolean published) { this.published = published; }

    public Timestamp getUploadedAt() { return uploadedAt; }
    public void setUploadedAt(Timestamp uploadedAt) { this.uploadedAt = uploadedAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
}
