package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bean.EventBean;
import com.connection.DBConnection;

public class EventDAO {

	public static boolean registerEvent(EventBean e, Connection conn) {
		boolean res = false;

		try (PreparedStatement pstmt = conn.prepareStatement(
				"INSERT INTO eventmaster (eid, ename, date, prize, image, quote) " + "VALUES (?, ?, ?, ?,?,?)")) {
			pstmt.setInt(1, 0);
			pstmt.setString(2, e.getEname());
			pstmt.setString(3, e.getDate());
			pstmt.setString(4, e.getPrize());
			pstmt.setString(5, e.getImage());
			pstmt.setString(6, e.getQuote());
			int rowsAffected = pstmt.executeUpdate();
			res = rowsAffected > 0;
		} catch (SQLException ex) {
			ex.printStackTrace(); // Consider using a logging framework in production
		}

		return res;
	}

	public static List<EventBean> getAllEvents() {
		List<EventBean> list = new ArrayList<>();

		try (Connection conn = DBConnection.getConnection()) {
			String sql = "SELECT * FROM eventmaster";
			PreparedStatement stmt = conn.prepareStatement(sql);
			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {
				EventBean event = new EventBean();
				event.setEid(rs.getInt("eid"));
				event.setEname(rs.getString("ename"));
				event.setPrize(rs.getString("prize"));
				event.setDate(rs.getString("date"));
				event.setQuote(rs.getString("quote"));
				event.setImage(rs.getString("image")); // assumes this is a URL or relative path

				list.add(event);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public static EventBean getEventDetails(int eid, Connection conn) {
		EventBean eb = new EventBean();

		String sql = "SELECT ename, date, prize, quote, image FROM eventmaster WHERE eid = ?";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, eid);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				eb.setEname(rs.getString("ename"));
				eb.setDate(rs.getString("date"));
				eb.setPrize(rs.getString("prize"));
				eb.setQuote(rs.getString("quote"));
				eb.setImage(rs.getString("image"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return eb;
	}

	public static boolean deleteEvent(int eid, Connection conn) {
		String sql = "DELETE FROM eventmaster WHERE eid = ?";
		try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setInt(1, eid);
			int rowsDeleted = pstmt.executeUpdate();
			return rowsDeleted > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}
}
