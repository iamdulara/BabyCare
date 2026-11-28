package com.babycare.util;

import java.io.InputStream;
import java.util.Properties;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

/**
 * Email sender for OTP and query responses.
 * Credentials come from db/app.properties (never hardcoded).
 */
public final class MailUtil {

    private static final Properties CFG = new Properties();

    static {
        try (InputStream in = MailUtil.class.getClassLoader()
                                .getResourceAsStream("db/app.properties")) {
            if (in != null) CFG.load(in);
        } catch (Exception e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private MailUtil() { }

    public static String adminEmail() {
        return CFG.getProperty("admin.email", "admin@babycare.local");
    }

    public static void send(String to, String subject, String body)
            throws MessagingException {

        final String user = CFG.getProperty("mail.user");
        final String pass = CFG.getProperty("mail.password");

        Properties p = new Properties();
        p.put("mail.smtp.host", CFG.getProperty("mail.host", "smtp.gmail.com"));
        p.put("mail.smtp.port", CFG.getProperty("mail.port", "587"));
        p.put("mail.smtp.auth", "true");
        p.put("mail.smtp.starttls.enable", "true");
        p.put("mail.smtp.connectiontimeout", "10000");
        p.put("mail.smtp.timeout", "10000");

        Session session = Session.getInstance(p, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(user, pass);
            }
        });

        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(CFG.getProperty("mail.from")));
        msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
        msg.setSubject(subject);
        msg.setText(body);
        Transport.send(msg);
    }
}