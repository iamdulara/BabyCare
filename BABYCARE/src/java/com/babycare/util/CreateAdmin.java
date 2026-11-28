
package com.babycare.util;

import com.babycare.dao.UserDAO;
import com.babycare.model.User;

public class CreateAdmin {

    public static void main(String[] args) {

        String email = "admin@babycare.com";
        String newPassword = "Admin@12345";

        try {
            UserDAO dao = new UserDAO();

            User admin = dao.findByEmail(email);

            if (admin == null) {
                System.out.println("Admin account not found.");
                return;
            }

            System.out.println("Account found.");
            System.out.println("User Type: " + admin.getUsertype());

            if (!"ADMIN".equalsIgnoreCase(admin.getUsertype())) {
                System.out.println("STOP: This account is not an ADMIN.");
                return;
            }

            String newHash = PasswordUtil.hash(newPassword);

            int result = dao.updatePassword(
                admin.getUserId(), newHash
            );

            if (result > 0) {
                System.out.println("ADMIN PASSWORD RESET SUCCESSFUL!");
                System.out.println("Email: " + email);
                System.out.println("New Password: " + newPassword);
            } else {
                System.out.println("Password reset failed.");
            }

        } catch (Exception e) {
            System.out.println("ERROR: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
