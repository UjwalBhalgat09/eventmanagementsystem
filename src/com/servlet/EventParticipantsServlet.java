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

import com.bean.ParticipantBean;
import com.controller.Controller;

@WebServlet("/EventParticipants")
public class EventParticipantsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public EventParticipantsServlet() {
		super();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Ensure user is logged in (same logic as your JSP session check)
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("email") == null) {
			response.sendRedirect("index.jsp");
			return;
		}

		try {
			// Get event ID from request
			String eidParam = request.getParameter("eid");
			if (eidParam == null || eidParam.trim().isEmpty()) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing event ID");
				return;
			}
			int eid = Integer.parseInt(eidParam);

			// Fetch student list for this event
			List<ParticipantBean> students = Controller.fetchAllStudentsByEvent(eid);

			// Put list & eid in request scope
			request.setAttribute("students", students);
			request.setAttribute("eid", eid);

			// Forward to JSP table page
			RequestDispatcher rd = request.getRequestDispatcher("ECDisplayEventParticipants.jsp");
			rd.forward(request, response);

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid event ID format");
		} catch (Exception e) {
			e.printStackTrace();
			throw new ServletException(e);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
