package com.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/RoleRedirect")
public class RoleRedirectServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		String role = null;
		Integer studentId = null;

		if (session != null) {
			role = (String) session.getAttribute("role");
			Object idObj = session.getAttribute("id");
			if (idObj instanceof Integer) {
				studentId = (Integer) idObj;
			}
		}

		if ("eventmanager".equalsIgnoreCase(role)) {
			RequestDispatcher rd = request.getRequestDispatcher("EventRegistration.jsp");
			rd.forward(request, response);
		} else if ("student".equalsIgnoreCase(role)) {
			if (studentId == null) {
				response.sendRedirect("error.jsp"); // no valid student id in session
				return;
			}
			// Optionally, you can fetch additional student-related data here and set as
			// request attributes
			// e.g., List<EventBean> registeredEvents =
			// Controller.getRegisteredEventsForStudent(studentId);
			// request.setAttribute("registeredEvents", registeredEvents);

			RequestDispatcher rd = request.getRequestDispatcher("StudentRegisteredEventDisplay.jsp");
			rd.forward(request, response);
		} else {
			response.sendRedirect("error.jsp");
		}
	}
}
