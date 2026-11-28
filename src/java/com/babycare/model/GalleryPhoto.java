
package com.babycare.model;

import java.sql.Timestamp;

public class GalleryPhoto {

    private int galleryId;
    private String childId;
    private String userId;
    private String imagePath;
    private String caption;
    private Timestamp uploadedAt;

    public GalleryPhoto() {
    }

    public GalleryPhoto(int galleryId, String childId, String userId,
                       String imagePath, String caption,
                       Timestamp uploadedAt) {
        this.galleryId = galleryId;
        this.childId = childId;
        this.userId = userId;
        this.imagePath = imagePath;
        this.caption = caption;
        this.uploadedAt = uploadedAt;
    }

    public int getGalleryId() {
        return galleryId;
    }

    public void setGalleryId(int galleryId) {
        this.galleryId = galleryId;
    }

    public String getChildId() {
        return childId;
    }

    public void setChildId(String childId) {
        this.childId = childId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public String getCaption() {
        return caption;
    }

    public void setCaption(String caption) {
        this.caption = caption;
    }

    public Timestamp getUploadedAt() {
        return uploadedAt;
    }

    public void setUploadedAt(Timestamp uploadedAt) {
        this.uploadedAt = uploadedAt;
    }
}
