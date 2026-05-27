package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.StudentBean;

public class StudentDAO {

	public static boolean insertStudent(StudentBean sb, Connection conn) {
		boolean isInserted = false;

		try {
			String sql = "INSERT INTO student(id, name, email, password , cpassword) VALUES (?, ?, ?, ?, ?)";
			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setInt(1, 0);
			ps.setString(2, sb.getName());
			ps.setString(3, sb.getEmail());
			ps.setString(4, sb.getPassword());
			ps.setString(5, sb.getCpassword());

			int rows = ps.executeUpdate();
			isInserted = rows > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		// TODO Auto-generated method stub
		return true;
	}

	public static StudentBean login(String email, String password, Connection conn) {
		StudentBean sb = null;

		try {
			String sql = "SELECT * FROM student WHERE email = ? AND password = ?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery(); // ✅ CORRECT

			if (rs.next()) {
				sb = new StudentBean();
				sb.setId(rs.getInt("id")); // ✅ This will now correctly set the ID
				sb.setName(rs.getString("name"));
				sb.setEmail(rs.getString("email"));
				sb.setPassword(rs.getString("password"));
				sb.setCpassword(rs.getString("cpassword"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return sb;
	}

}
