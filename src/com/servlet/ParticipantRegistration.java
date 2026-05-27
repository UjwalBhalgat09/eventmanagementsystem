package com.servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Base64;

import javax.mail.MessagingException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.bean.EventBean;
import com.bean.ParticipantBean;
import com.controller.Controller;

@WebServlet("/PEventRegister")
@MultipartConfig // Required for file upload
public class ParticipantRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private static final String SMTP_HOST = "smtp.gmail.com";
	private static final String SMTP_PORT = "587";
	private static final String EMAIL_FROM = "ujwalbhalgat19@gmail.com";
	private static final String EMAIL_PASSWORD = "kzlr lisx nhse mprg";

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		int tid = Integer.parseInt(request.getParameter("tid"));
		String review = request.getParameter("review");
		String qrFilename = request.getParameter("qr"); // QR image filename
		int eid = Integer.parseInt(request.getParameter("eid"));

		// Check user session for login
		Integer idObj = (Integer) request.getSession().getAttribute("id");
		if (idObj == null) {
			response.sendRedirect("index.jsp"); // user not logged in
			return;
		}
		int id = idObj;

		if (eid == 0 || id == 0) {
			response.sendRedirect("error.jsp");
			return;
		}

		// Handle file upload for payment proof
		Part paymentss = request.getPart("paymentss");
		String paymentFileName = null;
		if (paymentss != null && paymentss.getSubmittedFileName() != null
				&& !paymentss.getSubmittedFileName().isEmpty()) {
			paymentFileName = Paths.get(paymentss.getSubmittedFileName()).getFileName().toString();
			String uploadPath = getServletContext().getRealPath("") + File.separator + "paymentss";
			File uploadDir = new File(uploadPath);
			if (!uploadDir.exists()) {
				uploadDir.mkdir();
			}
			paymentss.write(uploadPath + File.separator + paymentFileName);
		}

		// Populate ParticipantBean
		ParticipantBean p = new ParticipantBean();
		p.setName(name);
		p.setEmail(email);
		p.setMobile(mobile);
		p.setTid(tid);
		p.setReview(review);
		p.setPaymentss(paymentFileName);
		p.setQr(qrFilename);
		p.setEid(eid);
		p.setId(id);

		// Check if already registered
		if (Controller.isAlreadyRegistered(id, eid)) {
			request.setAttribute("errorMessage", "You have already registered for this event.");
			RequestDispatcher rd = request.getRequestDispatcher("event_already_registered.jsp");
			rd.forward(request, response);
			return;
		}

		// Add participant registration
		boolean res = Controller.addParticipant(p);

		if (res) {
			EventBean event = Controller.getEventDetail(eid);
			String uploadPath = getServletContext().getRealPath("") + File.separator + "paymentss";

			// Send registration confirmation email asynchronously with QR code embedded
			new Thread(() -> {
				try {
					String qrBase64 = encodeFileToBase64(uploadPath, qrFilename);
					sendEventRegistrationEmail(p, event, qrBase64);
					System.out.println("Event registration email sent to: " + p.getEmail());
				} catch (Exception e) {
					System.err.println("Failed to send event registration email: " + e.getMessage());
				}
			}).start();

			// Forward to success page with event name attribute
			request.setAttribute("ename", event.getEname());
			RequestDispatcher rd = request.getRequestDispatcher("registration_success.jsp");
			rd.forward(request, response);
		} else {
			response.sendRedirect("registerfail.jsp");
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int eid = Integer.parseInt(request.getParameter("eid"));
		EventBean e = Controller.getEventDetail(eid);
		request.setAttribute("eid", e.getEid());
		request.setAttribute("ename", e.getEname());
		request.setAttribute("date", e.getDate());
		request.setAttribute("prize", e.getPrize());
		request.getRequestDispatcher("ParticipantRegistration.jsp").forward(request, response);
	}

	private String encodeFileToBase64(String dir, String fileName) throws IOException {
		if (fileName == null || fileName.trim().isEmpty()) {
			return "";
		}
		Path filePath = Paths.get(dir, fileName);
		byte[] fileContent = Files.readAllBytes(filePath);
		return Base64.getEncoder().encodeToString(fileContent);
	}

	private void sendEventRegistrationEmail(ParticipantBean p, EventBean event, String qrBase64)
			throws MessagingException {
		String subject = "Event Registration Confirmation - " + event.getEname();

		String qrImageTag = "";
		if (qrBase64 != null && !qrBase64.trim().isEmpty()) {
			qrImageTag = "<div style='text-align:center; margin-top:20px;'>" + "<p><strong>Your QR Code:</strong></p>"
					+ "<img src='data:image/png;base64," + qrBase64 + "' alt='QR Code' "
					+ "style='width:200px; height:200px; object-fit:contain; border:3px solid #ffd700; border-radius:15px;'/>"
					+ "</div>";
		}

		String body = "<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'>"
				+ "<title>Event Registration Confirmation</title>" + "<style>"
				+ "body {font-family: 'Quicksand', 'Poppins', Arial, sans-serif; background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%); margin: 0; padding: 20px; color: #070a1e;}"
				+ ".header {background: linear-gradient(90deg, #023063 80%, #e740c9 100%); padding: 15px; color: #ffd700; font-family: 'Luckiest Guy', cursive; font-size: 1.5rem; border-radius: 8px; text-align: center;}"
				+ ".content {background: white; border-radius: 12px; padding: 20px; box-shadow: 0 8px 38px 0 rgba(95,13,111,0.12); margin-top: 20px;}"
				+ "h3 {color: #5633d9; font-family: 'Luckiest Guy', cursive;}"
				+ "p {font-family: 'Poppins', Arial, sans-serif; font-size: 1rem;}"
				+ ".footer {margin-top: 30px; padding: 15px; background: linear-gradient(70deg, #023063 67%, #f236be 100%); color: white; font-family: 'Quicksand', Arial, sans-serif; font-size: 0.9rem; border-radius: 8px; text-align: center;}"
				+ "table {width: 100%; border-collapse: collapse; margin-top: 10px;}"
				+ "th, td {padding: 10px; text-align: left; border-bottom: 1px solid #ddd;}" + "</style>"
				+ "</head><body>" + "<div class='header'>SVPM's ITE Malegaon - College Events Portal</div>"
				+ "<div class='content'>" + "<h3>Hello " + p.getName() + ",</h3>"
				+ "<p>Thank you for registering for the event <strong>" + event.getEname() + "</strong>.</p>"
				+ "<table>" + "<tr><th>Event Name:</th><td>" + event.getEname() + "</td></tr>"
				+ "<tr><th>Date:</th><td>" + event.getDate() + "</td></tr>" + "<tr><th>Prize:</th><td>"
				+ event.getPrize() + "</td></tr>" + "<tr><th>Participant Email:</th><td>" + p.getEmail() + "</td></tr>"
				+ "<tr><th>Your Contact Number:</th><td>" + p.getMobile() + "</td></tr>" + "</table>" + qrImageTag
				+ "<p>Please save this email as your event registration confirmation and show your QR code at the event entry.</p>"
				+ "</div>" + "<div class='footer'>&copy; 2025-2026 SVPM's ITE Malegaon | All rights reserved</div>"
				+ "</body></html>";

		sendEmail(new String[] { p.getEmail() }, subject, body);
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
