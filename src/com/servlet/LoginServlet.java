package com.servlet;

import java.io.IOException;

import javax.mail.MessagingException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.StudentBean;
import com.controller.Controller;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final String SMTP_HOST = "smtp.gmail.com";
	private static final String SMTP_PORT = "587";
	private static final String EMAIL_FROM = "ujwalbhalgat19@gmail.com";
	private static final String EMAIL_PASSWORD = "kzlr lisx nhse mprg";

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String role = request.getParameter("role"); // 'student' or 'eventmanager'

		Controller controller = new Controller();
		StudentBean sbn = controller.handleLogin(email, password, role);

		if (sbn != null) {
			System.out.println("Logged in user: " + sbn.getName() + ", ID: " + sbn.getId());

			// Create session
			HttpSession session = request.getSession();
			session.setAttribute("email", sbn.getEmail());
			session.setAttribute("name", sbn.getName());
			session.setAttribute("id", sbn.getId());
			session.setAttribute("role", role);

			// Send login notification email asynchronously
			new Thread(() -> {
				try {
					sendLoginNotificationEmail(sbn, role);
					System.out.println("Login notification email sent to: " + sbn.getEmail());
				} catch (MessagingException e) {
					System.err.println("Failed to send login email: " + e.getMessage());
				}
			}).start();

			response.sendRedirect("dashboard.jsp");
		} else {
			response.sendRedirect("loginerror.jsp");
		}
	}

	/*
	 * private void sendLoginNotificationEmail(StudentBean sbn) throws
	 * MessagingException { String subject =
	 * "Login Notification - College Events Portal"; String body = "<h3>Hello " +
	 * sbn.getName() + ",</h3>" +
	 * "<p>You have successfully logged in to your account.</p>" +
	 * "<p>If this was not you, please reset your password immediately.</p>";
	 * 
	 * sendEmail(new String[] { sbn.getEmail() }, subject, body); }
	 */
	private void sendLoginNotificationEmail(StudentBean sbn, String role) throws MessagingException {
		String roleFormatted = role.equalsIgnoreCase("student") ? "Student" : "Event Coordinator";
		String subject = "Login Notification - College Events Portal";
		String body = "<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'>"
				+ "<title>Login Notification</title>" + "<style>" +
				/* Inline essential styles adapted from your theme */
				"body {font-family: 'Quicksand', 'Poppins', Arial, sans-serif; background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%); margin: 0; padding: 20px; color: #070a1e;}"
				+ ".header {background: linear-gradient(90deg, #023063 80%, #e740c9 100%); padding: 15px; color: #ffd700; font-family: 'Luckiest Guy', cursive; font-size: 1.5rem; border-radius: 8px; text-align: center;}"
				+ ".content {background: white; border-radius: 12px; padding: 20px; box-shadow: 0 8px 38px 0 rgba(95,13,111,0.12); margin-top: 20px;}"
				+ "h3 {color: #5633d9; font-family: 'Luckiest Guy', cursive;}"
				+ "p {font-family: 'Poppins', Arial, sans-serif; font-size: 1rem;}"
				+ ".footer {margin-top: 30px; padding: 15px; background: linear-gradient(70deg, #023063 67%, #f236be 100%); color: white; font-family: 'Quicksand', Arial, sans-serif; font-size: 0.9rem; border-radius: 8px; text-align: center;}"
				+ "</style>" + "</head><body>" + "<div class='header'>SVPM's ITE Malegaon - College Events Portal</div>"
				+ "<div class='content'>" + "<h3>Hello " + sbn.getName() + ",</h3>"
				+ "<p>You have successfully logged in to your account as a <strong>" + roleFormatted + "</strong>.</p>"
				+ "<p>If this was not you, please reset your password immediately.</p>" + "</div>"
				+ "<div class='footer'>&copy; 2025-2026 SVPM's ITE Malegaon | All rights reserved</div>"
				+ "</body></html>";
		sendEmail(new String[] { sbn.getEmail() }, subject, body);
	}

	private void sendEmail(String[] recipients, String subject, String body) throws MessagingException {
		java.util.Properties props = new java.util.Properties();
		props.put("mail.smtp.host", SMTP_HOST);
		props.put("mail.smtp.port", SMTP_PORT);
		props.put("mail.smtp.starttls.enable", "true");
		props.put("mail.smtp.auth", "true");
		props.put("mail.smtp.connectiontimeout", "10000");
		props.put("mail.smtp.timeout", "10000");

		javax.mail.Authenticator auth = new javax.mail.Authenticator() {
			protected javax.mail.PasswordAuthentication getPasswordAuthentication() {
				return new javax.mail.PasswordAuthentication(EMAIL_FROM, EMAIL_PASSWORD);
			}
		};

		javax.mail.Session session = javax.mail.Session.getInstance(props, auth);

		javax.mail.Message msg = new javax.mail.internet.MimeMessage(session);
		msg.setFrom(new javax.mail.internet.InternetAddress(EMAIL_FROM));

		javax.mail.internet.InternetAddress[] addressTo = new javax.mail.internet.InternetAddress[recipients.length];
		for (int i = 0; i < recipients.length; i++) {
			addressTo[i] = new javax.mail.internet.InternetAddress(recipients[i]);
		}
		msg.setRecipients(javax.mail.Message.RecipientType.TO, addressTo);
		msg.setSubject(subject);
		msg.setContent(body, "text/html; charset=utf-8");

		javax.mail.Transport.send(msg);

		System.out.println("📧 Email sent to: " + String.join(", ", recipients));
	}
}
