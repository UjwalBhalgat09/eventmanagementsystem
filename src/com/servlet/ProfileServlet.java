package com.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.EventBean;
import com.bean.StudentBean;
import com.controller.Controller;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Try to read id from request parameter first
		String sidParam = request.getParameter("id");
		Integer sid = null;

		if (sidParam != null) {
			try {
				sid = Integer.parseInt(sidParam);
				/* System.out.println("DEBUG: Got studentId from URL = " + sid); */
			} catch (NumberFormatException e) {
				System.out.println("ERROR: Invalid id parameter: " + sidParam);
			}
		}

		// If not found in URL, fallback to session
		if (sid == null) {
			HttpSession session = request.getSession(false);
			if (session != null && session.getAttribute("id") != null) {
				sid = (int) session
						.getAttribute("id");/*
											 * System.out.println("DEBUG: Got studentId from session = " + sid);
											 */
			}
		}

		// If still null → redirect to login
		if (sid == null) {
			response.sendRedirect("index.jsp");
			return;
		}

		// Fetch student details
		StudentBean student = Controller.getStudentById(sid);
		if (student == null) {
			System.out.println("ERROR: No student found for id = " + sid);
		}

		// Fetch registered events
		List<EventBean> registeredEvents = Controller.getRegisteredEventsByStudentId(sid);

		request.setAttribute("student", student);
		request.setAttribute("registeredEvents", registeredEvents);

		RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
		rd.forward(request, response);
	}
}

/*
 * @WebServlet("/ProfileServlet") public class ProfileServlet extends
 * HttpServlet { private static final long serialVersionUID = 1L;
 * 
 * @Override protected void doGet(HttpServletRequest request,
 * HttpServletResponse response) throws ServletException, IOException {
 * HttpSession session = request.getSession(false);
 * 
 * if (session == null || session.getAttribute("id") == null) {
 * response.sendRedirect("index.jsp"); return; }
 * 
 * int sid = (int) session.getAttribute("id");
 * System.out.println("DEBUG: Loading profile for studentId = " + sid);
 * 
 * // Fetch student details StudentBean student =
 * Controller.getStudentById(sid); if (student == null) {
 * System.out.println("ERROR: No student found for id = " + sid); }
 * 
 * // Fetch registered events List<EventBean> registeredEvents =
 * Controller.getRegisteredEventsByStudentId(sid);
 * 
 * request.setAttribute("student", student);
 * request.setAttribute("registeredEvents", registeredEvents);
 * 
 * RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
 * rd.forward(request, response); }
 */
