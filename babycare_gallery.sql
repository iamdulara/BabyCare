USE babycare_db;

CREATE TABLE child_gallery (
    gallery_id INT AUTO_INCREMENT PRIMARY KEY,
    child_id VARCHAR(20) NOT NULL,
    user_id VARCHAR(20) NOT NULL,
    image_path VARCHAR(255) NOT NULL,
    caption VARCHAR(255) DEFAULT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_gallery_child (child_id),
    INDEX idx_gallery_user (user_id),

    CONSTRAINT fk_gallery_child
        FOREIGN KEY (child_id)
        REFERENCES childinfo(child_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_gallery_user
        FOREIGN KEY (user_id)
        REFERENCES user_detail(user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
USE babycare_db;

DESCRIBE child_gallery;
-- BABYCARE Public Gallery - Migration (safe additive change)
-- Run this against the existing babycare_db database.
-- This table is intentionally separate from the Parent's private child_gallery.

USE babycare_db;

CREATE TABLE IF NOT EXISTS public_gallery (
    public_gallery_id INT NOT NULL AUTO_INCREMENT,
    image_path VARCHAR(255) NOT NULL,
    title VARCHAR(150) NOT NULL,
    caption TEXT NULL,
    is_published TINYINT(1) NOT NULL DEFAULT 0,
    uploaded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (public_gallery_id),
    INDEX idx_public_gallery_published (is_published),
    INDEX idx_public_gallery_uploaded (uploaded_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
USE babycare_db;
SHOW TABLES;