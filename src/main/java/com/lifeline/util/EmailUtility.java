package com.lifeline.util;

import java.util.Properties;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class EmailUtility {

    private static final String SENDER_EMAIL = "YOUR_EMAIL_HERE";
    private static final String APP_PASSWORD = "YOUR_APP_PASSWORD_HERE";

    public static void sendEmail(String toAddress, String donorName) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SENDER_EMAIL, APP_PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(SENDER_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toAddress));
            message.setSubject("Urgent Blood Request - LifeLine Blood Link");

            String htmlContent = "<!DOCTYPE html>"
                    + "<html>"
                    + "<head>"
                    + "<style>"
                    + "body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f4f4f4; }"
                    + ".container { max-width: 600px; margin: 20px auto; background-color: #ffffff; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }"
                    + ".header { background-color: #d9534f; color: #ffffff; padding: 20px; text-align: center; }"
                    + ".header h1 { margin: 0; font-size: 24px; }"
                    + ".content { padding: 30px; color: #333333; line-height: 1.6; }"
                    + ".btn-container { text-align: center; margin-top: 30px; }"
                    + ".btn { background-color: #d9534f; color: #ffffff; padding: 12px 24px; text-decoration: none; border-radius: 4px; font-weight: bold; display: inline-block; }"
                    + ".footer { background-color: #eeeeee; padding: 10px; text-align: center; font-size: 12px; color: #777777; }"
                    + "</style>"
                    + "</head>"
                    + "<body>"
                    + "<div class='container'>"
                    + "<div class='header'>"
                    + "<h1>LifeLine Blood Link</h1>"
                    + "</div>"
                    + "<div class='content'>"
                    + "<p>Dear " + donorName + ",</p>"
                    + "<p>We have an urgent request for blood donation. Your generous contribution can save a life.</p>"
                    + "<p>Please contact us immediately if you are available to donate.</p>"
                    + "<div class='btn-container'>"
                    + "<a href='#' class='btn'>Contact Now</a>"
                    + "</div>"
                    + "</div>"
                    + "<div class='footer'>"
                    + "<p>&copy; 2024 LifeLine Blood Link. All rights reserved.</p>"
                    + "</div>"
                    + "</div>"
                    + "</body>"
                    + "</html>";

            message.setContent(htmlContent, "text/html; charset=utf-8");

            Transport.send(message);
            System.out.println("Email sent successfully to " + toAddress);

        } catch (MessagingException e) {
            e.printStackTrace();
            throw new RuntimeException("Error sending email: " + e.getMessage());
        }
    }
}
