package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.bean.EventBean;
import com.bean.StudentBean;

public class ProfileDAO {

	public static StudentBean getStudentById(int sid, Connection conn) {
		StudentBean student = null;
		String sql = "SELECT id, name, email, password, cpassword FROM student WHERE id = ?";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, sid);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				student = new StudentBean();
				student.setId(rs.getInt("id"));
				student.setName(rs.getString("name"));
				student.setEmail(rs.getString("email"));
				student.setPassword(rs.getString("password"));
				student.setCpassword(rs.getString("cpassword"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return student;
	}

	public static List<EventBean> getRegisteredEventsByStudentId(int sid, Connection conn) {
		List<EventBean> events = new ArrayList<>();

		String sql = "SELECT e.eid, e.ename, e.date, e.prize, e.quote, e.image " + "FROM eventmaster e "
				+ "JOIN participantregistration p ON e.eid = p.eid " + "WHERE p.id = ?";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, sid);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				EventBean event = new EventBean();
				event.setEid(rs.getInt("eid"));
				event.setEname(rs.getString("ename"));
				event.setDate(rs.getString("date")); // matches your bean (String type)
				event.setPrize(rs.getString("prize"));
				event.setQuote(rs.getString("quote"));
				event.setImage(rs.getString("image"));
				events.add(event);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return events;
	}
}
