package com.servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.bean.EventBean;
import com.controller.Controller;

@WebServlet("/eventRegister")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 5 * 1024 * 1024)
public class EventRegister extends HttpServlet {

	/*
	 * protected void doPost(HttpServletRequest request, HttpServletResponse
	 * response) throws ServletException, IOException {
	 * 
	 * String ename = request.getParameter("ename"); String date =
	 * request.getParameter("date"); String prize = request.getParameter("prize");
	 * String quote = request.getParameter("quote");
	 * 
	 * Part imagePart = request.getPart("image"); String fileName =
	 * Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
	 * 
	 * // Save image to server (e.g., /uploads) String uploadPath =
	 * getServletContext().getRealPath("") + File.separator + "uploads"; File
	 * uploadDir = new File(uploadPath); if (!uploadDir.exists()) uploadDir.mkdir();
	 * 
	 * imagePart.write(uploadPath + File.separator + fileName);
	 * 
	 * // Now save data to DB EventBean event = new EventBean();
	 * event.setEname(ename); event.setDate(date); event.setPrize(prize);
	 * event.setQuote(quote); event.setImage(fileName); // Only file name stored in
	 * DB
	 * 
	 * boolean result = Controller.registerEvent(event);
	 * 
	 * if (result == true) { response.sendRedirect("dashboard.jsp?result=true"); }
	 * else { response.sendRedirect("dashboard.jsp?result=false"); }
	 * 
	 * }
	 */

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String ename = request.getParameter("ename");
		String date = request.getParameter("date");
		String prize = request.getParameter("prize");
		String quote = request.getParameter("quote");

		Part imagePart = request.getPart("image");
		String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();

		// Save image to server (e.g., /uploads)
		String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
		File uploadDir = new File(uploadPath);
		if (!uploadDir.exists())
			uploadDir.mkdir();

		imagePart.write(uploadPath + File.separator + fileName);

		// Now save data to DB
		EventBean event = new EventBean();
		event.setEname(ename);
		event.setDate(date);
		event.setPrize(prize);
		event.setQuote(quote);
		event.setImage(fileName); // Only file name stored in DB

		boolean result = Controller.registerEvent(event);

		HttpSession session = request.getSession(false);
		String managerEmail = null;
		String managerName = null;
		if (session != null) {
			managerEmail = (String) session.getAttribute("email");
			managerName = (String) session.getAttribute("name");
		}

		if (result == true) {
			// Send notification email to logged-in event manager
			if (managerEmail != null && managerName != null) {
				try {
					sendEventAddedEmail(managerEmail, managerName, event);
				} catch (Exception e) {
					e.printStackTrace();
					// Logging can be added here in production
				}
			}
			response.sendRedirect("dashboard.jsp?result=true");
		} else {
			response.sendRedirect("dashboard.jsp?result=false");
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false); // Get session, don't create new one if none exists
		String role = null;

		if (session != null) {
			role = (String) session.getAttribute("role"); // Get role from session attribute
		}

		if ("eventmanager".equalsIgnoreCase(role)) {
			RequestDispatcher rd = request.getRequestDispatcher("EventRegistration.jsp");
			rd.forward(request, response);
		} else {
			response.sendRedirect("error.jsp");
		}
	}

	/*
	 * private void sendEventAddedEmail(String email, String name, EventBean event)
	 * throws Exception { String subject =
	 * "Event Added Successfully - College Events Portal";
	 * 
	 * String body = "<html><body>" + "<h3>Dear " + name + ",</h3>" +
	 * "<p>Your event <strong>" + event.getEname() +
	 * "</strong> scheduled on <strong>" + event.getDate() + "</strong> " +
	 * "has been added successfully.</p>" +
	 * "<p>Thank you for managing the events on our portal.</p>" +
	 * "<br><p>Regards,<br>College Events Team</p>" + "</body></html>";
	 * 
	 * // Use your mail sending utility class here SendMailUsingAuthentication
	 * mailer = new SendMailUsingAuthentication(); mailer.postMail(new String[] {
	 * email }, subject, body, "ujwalbhalgat19@gmail.com"); }
	 */
	private void sendEventAddedEmail(String email, String name, EventBean event) throws Exception {
		String subject = "Event Added Successfully - College Events Portal";

		String body = "<!DOCTYPE html>" + "<html lang='en'>" + "<head><meta charset='UTF-8'>"
				+ "<title>Event Added Successfully</title>" + "<style>"
				+ "body {font-family: 'Poppins', Arial, sans-serif; background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%); padding: 20px;}"
				+ ".header {background: linear-gradient(90deg, #023063 80%, #e740c9 100%); padding: 15px; color: white; font-size: 1.5rem; border-radius: 8px; text-align: center; font-family: 'Luckiest Guy', cursive;}"
				+ ".content {background: white; padding: 20px; border-radius: 12px; margin-top: 20px; box-shadow: 0 8px 38px rgba(0,0,0,0.1); color: #070a1ebd;}"
				+ "h3 {color: #e61db0; font-family: 'Luckiest Guy', cursive;}" + "p {font-size: 1rem;}"
				+ ".footer {margin-top: 30px; padding: 15px; background: #333; color: white; border-radius: 8px; text-align: center; font-size: 0.9rem;}"
				+ "</style>" + "</head>" + "<body>"
				+ "<div class='header'>SVPM's ITE Malegaon - College Events Portal</div>" + "<div class='content'>"
				+ "<h3>Event Added Successfully</h3>" + "<p>Dear " + name + ",</p>" + "<p>Your event <strong>"
				+ event.getEname() + "</strong> scheduled on <strong>" + event.getDate()
				+ "</strong> has been successfully added to the system.</p>"
				+ "<p>Thank you for managing the events on our portal.</p>" + "</div>"
				+ "<div class='footer'>&copy; 2025-2026 SVPM's ITE Malegaon | All rights reserved</div>"
				+ "</body></html>";

		SendMailUsingAuthentication mailer = new SendMailUsingAuthentication();
		mailer.postMail(new String[] { email }, subject, body, "ujwalbhalgat19@gmail.com");
	}

}
