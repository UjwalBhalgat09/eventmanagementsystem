package com.controller;

import java.sql.Connection;
import java.util.List;

import com.bean.EventBean;
import com.bean.ParticipantBean;
import com.bean.StudentBean;
import com.connection.DBConnection;
import com.dao.EventDAO;
import com.dao.LoginDAO;
import com.dao.ParticipantDAO;
import com.dao.ProfileDAO;
import com.dao.StudentDAO;

public class Controller {
	static Connection conn = new DBConnection().getConnection();

	public static boolean registerStudent(StudentBean sb) {
		boolean res = StudentDAO.insertStudent(sb, conn);
		return res;
	}

	public static StudentBean handleLogin(String email, String password, String role) {
		StudentBean sbn = LoginDAO.validateStudent(email, password, role, conn);
		return sbn;
	}

	public static boolean registerEvent(EventBean e) {
		boolean res = EventDAO.registerEvent(e, conn);
		return res;
	}

	public static List<EventBean> fetchAllEvents() {
		return EventDAO.getAllEvents();
	}

	public static boolean addParticipant(ParticipantBean p) {
		boolean res = ParticipantDAO.addParticpants(p, conn);
		return res;
	}

	public static EventBean getEventDetail(int eid) {
		EventBean res = EventDAO.getEventDetails(eid, conn);
		return res;
	}

	public static List<EventBean> fetchStudnetEvents(int id) {
		List<EventBean> eb = ParticipantDAO.fetchStudnetEvents(id, conn);
		return eb;
	}

	public static List<ParticipantBean> fetchAllStudentsByEvent(int eid) {
		List<ParticipantBean> list = ParticipantDAO.fetchAllStudentsByEvent(eid, conn);
		return list;

	}

	public static boolean isEmailExists(String email) {
		boolean res = LoginDAO.checkEmailExists(email, conn);
		return res;
	}

	public static StudentBean getStudentById(int sid) {
		StudentBean student = ProfileDAO.getStudentById(sid, conn);
		return student;
	}

	public static List<EventBean> getRegisteredEventsByStudentId(int sid) {
		List<EventBean> registeredEvents = ProfileDAO.getRegisteredEventsByStudentId(sid, conn);
		return registeredEvents;
	}

	public static boolean isAlreadyRegistered(int id, int eid) {
		boolean res = ParticipantDAO.isAlreadyRegistered(id, eid, conn);
		return res;
	}

	public static List<Integer> getRegisteredEventIdsForStudent(int id) {
		List<Integer> res = ParticipantDAO.getRegisteredEventIdsForStudent(id, conn);
		return res;
	}

	public static boolean deleteEvent(int eid) {
		boolean res = EventDAO.deleteEvent(eid, conn);
		return res;
	}

	/*
	 * public static List<CoordinatorBean> getEventCoordinators(int eid) {
	 * List<CoordinatorBean> res = EventDAO.getEventCoordinators(eid, conn); return
	 * res; }
	 */

	/*
	 * public StudentBean login(String email, String password) { StudentBean sbn =
	 * StudentDAO.login(email, password, conn); return sbn; }
	 */

}
