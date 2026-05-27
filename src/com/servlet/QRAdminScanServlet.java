package com.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.ParticipantBean;
import com.controller.Controller;

/**
 * Servlet implementation class QRAdminScanServlet
 */
@WebServlet("/QRAdminScanServlet")
public class QRAdminScanServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public QRAdminScanServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int eid = Integer.parseInt(request.getParameter("eid"));

		// Fetch participants for this event
		List<ParticipantBean> students = Controller.fetchAllStudentsByEvent(eid);

		// Put in request scope
		request.setAttribute("students", students);

		// Forward to JSP 2
		RequestDispatcher rd = request.getRequestDispatcher("QRScanAdmin.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}

}
