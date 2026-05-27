package com.servlet;

import java.io.IOException;
import java.util.Random;

import javax.mail.MessagingException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.EventBean;
import com.controller.Controller;

@WebServlet("/DeleteEventServlet")
public class DeleteEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final long OTP_VALIDITY_DURATION = 7 * 60 * 1000; // 7 minutes

	public DeleteEventServlet() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();

		String managerName = (String) session.getAttribute("name");
		String managerEmail = (String) session.getAttribute("email");

		String action = request.getParameter("action");
		String eidStr = request.getParameter("eid");

		// Step 1: Handle OTP request action - send OTP to logged-in coordinator
		if ("requestOtp".equals(action) && eidStr != null) {
			if (managerEmail == null || managerName == null) {
				response.sendRedirect("dashboard.jsp?error=User+not+logged+in");
				return;
			}
			String otp = generateOTP(6);
			session.setAttribute("deleteOTP", otp);
			session.setAttribute("deleteOTPTimestamp", System.currentTimeMillis());

			try {
				sendOtpEmail(managerEmail, managerName, otp);
				response.sendRedirect("dashboard.jsp?message=OTP+sent+to+your+email");
			} catch (MessagingException e) {
				e.printStackTrace();
				response.sendRedirect("dashboard.jsp?error=Failed+to+send+OTP");
			}
			return;
		}

		// Step 2: Validate OTP and delete event
		String enteredOtp = request.getParameter("otp");
		String sessionOtp = (String) session.getAttribute("deleteOTP");
		Long otpTimestamp = (Long) session.getAttribute("deleteOTPTimestamp");

		// Debug print statements to diagnose OTP validation issues
		System.out.println("Entered OTP: " + enteredOtp);
		System.out.println("Session OTP: " + sessionOtp);
		System.out.println("OTP Timestamp: " + otpTimestamp);
		System.out.println("Current Time: " + System.currentTimeMillis());
		if (otpTimestamp != null) {
			System.out.println("Time Diff: " + (System.currentTimeMillis() - otpTimestamp));
		} else {
			System.out.println("OTP Timestamp is null");
		}

		if (enteredOtp == null || sessionOtp == null || otpTimestamp == null) {
			response.sendRedirect("dashboard.jsp?error=Invalid+or+Expired+OTP");
			return;
		}

		long currentTime = System.currentTimeMillis();
		if (!enteredOtp.equals(sessionOtp) || (currentTime - otpTimestamp) > OTP_VALIDITY_DURATION) {
			// Clear expired or invalid OTP info from session
			session.removeAttribute("deleteOTP");
			session.removeAttribute("deleteOTPTimestamp");
			response.sendRedirect("dashboard.jsp?error=Invalid+or+Expired+OTP");
			return;
		}

		if (eidStr != null) {
			try {
				int eid = Integer.parseInt(eidStr);
				EventBean event = Controller.getEventDetail(eid);
				if (event == null) {
					response.sendRedirect("error.jsp?error=Event+not+found");
					return;
				}

				boolean isDeleted = Controller.deleteEvent(eid);
				if (isDeleted) {
					// Notify only the logged-in coordinator
					String[] recipients = new String[] { managerEmail };
					try {
						sendEventDeletionEmail(event, managerName, recipients);
					} catch (MessagingException e) {
						e.printStackTrace();
						System.out.println("⚠️ Email sending failed.");
					}
					// Clear OTP info after successful deletion
					session.removeAttribute("deleteOTP");
					session.removeAttribute("deleteOTPTimestamp");

					response.sendRedirect("dashboard.jsp?message=Event+deleted+successfully");
				} else {
					response.sendRedirect("dashboard.jsp?error=Could+not+delete+event");
				}
			} catch (NumberFormatException e) {
				e.printStackTrace();
				response.sendRedirect("error.jsp?error=Invalid+Event+ID");
			}
		} else {
			response.sendRedirect("error.jsp?error=Missing+Event+ID");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}

	public static String generateOTP(int length) {
		String numbers = "0123456789";
		Random random = new Random();
		StringBuilder otp = new StringBuilder(length);
		for (int i = 0; i < length; i++) {
			otp.append(numbers.charAt(random.nextInt(numbers.length())));
		}
		return otp.toString();
	}

	private void sendOtpEmail(String email, String manager, String otp) throws MessagingException {
		String subject = "SVPM's ITE Malegaon - OTP for Event Deletion Request";
		String body = "<h3>Your OTP for event deletion is: " + otp + "</h3>" + "<p>Requested by: " + manager + "</p>"
				+ "<p>This OTP is valid for 7 minutes.</p>";

		SendMailUsingAuthentication mailer = new SendMailUsingAuthentication();
		mailer.postMail(new String[] { email }, subject, body, "ujwalbhalgat19@gmail.com");
	}

	private void sendEventDeletionEmail(EventBean event, String manager, String[] recipients)
			throws MessagingException {
		String subject = "Event Deletion Notification - College Events Portal";

		String body = "<!DOCTYPE html>" + "<html lang='en'>" + "<head><meta charset='UTF-8'>"
				+ "<title>Event Deletion</title>" + "<style>"
				+ "body {font-family: 'Poppins', Arial, sans-serif; background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%); padding: 20px;}"
				+ ".header {background: linear-gradient(90deg, #023063 80%, #e740c9 100%); padding: 15px; color: white; font-size: 1.5rem; border-radius: 8px; text-align: center; font-family: 'Luckiest Guy', cursive;}"
				+ ".content {background: white; padding: 20px; border-radius: 12px; margin-top: 20px; box-shadow: 0 8px 38px rgba(0,0,0,0.1); color: #070a1ebd;}"
				+ "h3 {color: #e61db0; font-family: 'Luckiest Guy', cursive;}" + "p {font-size: 1rem;}"
				+ ".footer {margin-top: 30px; padding: 15px; background: #333; color: white; border-radius: 8px; text-align: center; font-size: 0.9rem;}"
				+ "</style>" + "</head>" + "<body>"
				+ "<div class='header'>SVPM's ITE Malegaon - College Events Portal</div>" + "<div class='content'>"
				+ "<h3>Event Deleted</h3>" + "<p><strong>Event Name:</strong> " + event.getEname() + "</p>"
				+ "<p><strong>Date:</strong> " + event.getDate() + "</p>" + "<p><strong>Deleted By:</strong> " + manager
				+ "</p>" + "<p style='color:#e61db0;'>⚠️ This event has been removed from the system.</p>" + "</div>"
				+ "<div class='footer'>&copy; 2025-2026 SVPM's ITE Malegaon | All rights reserved</div>"
				+ "</body></html>";

		SendMailUsingAuthentication mailer = new SendMailUsingAuthentication();
		mailer.postMail(recipients, subject, body, "ujwalbhalgat19@gmail.com");
	}

	/*
	 * private void sendEventDeletionEmail(EventBean event, String manager, String[]
	 * recipients) throws MessagingException { String subject =
	 * "Event Deletion Notification - College Events Portal";
	 * 
	 * String body = "<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'>" +
	 * "<title>Event Deletion</title>" +
	 * "<style>body {font-family: 'Poppins', Arial, sans-serif; background: #f0f4ff; padding: 20px;}"
	 * +
	 * ".header {background: linear-gradient(90deg, #a020f0 70%, #ff4081 100%); padding: 15px; color: white; font-size: 1.5rem; border-radius: 8px; text-align: center;}"
	 * +
	 * ".content {background: white; padding: 20px; border-radius: 12px; margin-top: 20px; box-shadow: 0 8px 38px rgba(0,0,0,0.1);}"
	 * + "h3 {color: #a020f0;} p {font-size: 1rem;}" +
	 * ".footer {margin-top: 30px; padding: 15px; background: #333; color: white; border-radius: 8px; text-align: center; font-size: 0.9rem;}"
	 * + "</style></head><body>" +
	 * "<div class='header'>SVPM's ITE Malegaon - College Events Portal</div>" +
	 * "<div class='content'><h3>Event Deleted</h3>" +
	 * "<p><strong>Event Name:</strong> " + event.getEname() + "</p>" +
	 * "<p><strong>Date:</strong> " + event.getDate() + "</p>" +
	 * "<p><strong>Deleted By:</strong> " + manager + "</p>" +
	 * "<p>⚠️ This event has been removed from the system.</p></div>" +
	 * "<div class='footer'>&copy; 2025-2026 SVPM's ITE Malegaon | All rights reserved</div>"
	 * + "</body></html>";
	 * 
	 * SendMailUsingAuthentication mailer = new SendMailUsingAuthentication();
	 * mailer.postMail(recipients, subject, body, "ujwalbhalgat19@gmail.com"); }
	 */
}
