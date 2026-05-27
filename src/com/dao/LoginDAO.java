package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.StudentBean;

public class LoginDAO {

	public static StudentBean validateStudent(String email, String password, String role, Connection con) {
		String query;
		StudentBean sbn = new StudentBean();

		try {
			if ("student".equalsIgnoreCase(role)) {
				query = "SELECT * FROM student WHERE email = ? AND password = ?";
			} else if ("eventmanager".equalsIgnoreCase(role)) {
				query = "SELECT * FROM eventmanager WHERE email = ? AND password = ?";
			} else {
				return sbn = null; // Invalid role
			}

			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setString(1, email);
				ps.setString(2, password);

				try (ResultSet rs = ps.executeQuery()) {
					if (rs.next()) {
						sbn.setId(rs.getInt("id"));
						sbn.setEmail(rs.getString("email"));
						sbn.setName(rs.getString("name"));
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return sbn;
	}

	public static boolean checkEmailExists(String email, Connection conn) {
		boolean exists = false;
		String sql = "SELECT COUNT(*) FROM student WHERE email = ?";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, email);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					exists = rs.getInt(1) > 0;
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return exists;
	}
}
