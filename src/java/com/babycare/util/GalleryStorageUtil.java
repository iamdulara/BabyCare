package com.babycare.util;

import java.io.File;

/** Persistent upload storage outside the Tomcat deployment directory. */
public final class GalleryStorageUtil {
    private GalleryStorageUtil() {}

    public static File getStorageRoot() {
        String configured = System.getProperty("babycare.upload.dir");
        if (configured == null || configured.trim().isEmpty()) {
            configured = System.getProperty("user.home") + File.separator + "BABYCARE_UPLOADS";
        }
        File root = new File(configured);
        if (!root.exists() && !root.mkdirs()) {
            throw new IllegalStateException("Cannot create persistent upload storage: " + root.getAbsolutePath());
        }
        return root;
    }

    public static File getGalleryDir(String folder) {
        File dir = new File(getStorageRoot(), folder);
        if (!dir.exists() && !dir.mkdirs()) {
            throw new IllegalStateException("Cannot create upload folder: " + dir.getAbsolutePath());
        }
        return dir;
    }
}
