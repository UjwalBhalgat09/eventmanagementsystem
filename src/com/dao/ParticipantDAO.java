package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bean.EventBean;
import com.bean.ParticipantBean;
import com.connection.DBConnection;
import com.util.Qrcode;

public class ParticipantDAO {

	public static boolean addParticpants(ParticipantBean p, Connection conn) {
		boolean res = false;
		String sql = "INSERT INTO participantregistration (rid,eid, id,name, email, mobile, tid, paymentss, review,qr) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, 0);
			ps.setInt(2, p.getEid());
			ps.setInt(3, p.getId());
			ps.setString(4, p.getName());
			ps.setString(5, p.getEmail());
			ps.setString(6, p.getMobile());
			ps.setInt(7, p.getTid());
			ps.setString(8, p.getPaymentss());
			ps.setString(9, p.getReview());

			String qrcode = null;
			if (p.getQr().equalsIgnoreCase("")) {
				qrcode = "101";
				// max
				int maxid = getSaleUPIMaxId(conn);
				maxid++;

				if (maxid <= 9) {
					qrcode = qrcode + "000" + maxid;
				} else if (maxid >= 10 && maxid <= 99) {
					qrcode = qrcode + "00" + maxid;
				} else if (maxid >= 100 && maxid <= 999) {
					qrcode = qrcode + "0" + maxid;
				} else {
					qrcode = qrcode + maxid;
				}
			} else {
				qrcode = p.getQr();
			}

			String qrdetails = p.getId() + " " + p.getName() + " " + p.getMobile() + " " + p.getTid() + " "
					+ p.getPaymentss() + " " + p.getRid() + p.getEid();

			String qrname = new Qrcode().generate_qr(String.valueOf(qrcode) + ".png", String.valueOf(qrdetails));
			ps.setString(10, qrname);

			int i = ps.executeUpdate();
			if (i > 0)
				res = true;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return res;
	}

	public static List<EventBean> fetchStudnetEvents(int id, Connection conn) {
		System.out.println("id = " + id);
		List<EventBean> list = new ArrayList<>();
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			conn = DBConnection.getConnection();
			String sql = "SELECT em.ename, em.date, em.prize, em.quote, em.image " + "FROM participantregistration pr "
					+ "JOIN eventmaster em ON pr.eid = em.eid " + "WHERE pr.id = ?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, id);

			rs = ps.executeQuery();
			while (rs.next()) {
				EventBean e = new EventBean();
				e.setEname(rs.getString("ename"));
				e.setDate(rs.getString("date"));
				e.setPrize(rs.getString("prize"));
				e.setQuote(rs.getString("quote"));
				e.setImage(rs.getString("image"));
				list.add(e);
			}
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return list;
	}

	public static List<ParticipantBean> fetchAllStudentsByEvent(int eid, Connection conn) {
		List<ParticipantBean> participants = new ArrayList<>();

		String sql = "SELECT id, name, email, mobile, tid, qr FROM participantregistration WHERE eid = ?";
		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, eid);

			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					ParticipantBean pb = new ParticipantBean();
					pb.setId(rs.getInt("id"));
					pb.setName(rs.getString("name"));
					pb.setEmail(rs.getString("email"));
					pb.setMobile(rs.getString("mobile"));
					pb.setTid(rs.getInt("tid"));
					pb.setQr(rs.getString("qr"));

					participants.add(pb);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}

		return participants;
	}

	public static int getSaleUPIMaxId(Connection con) {
		// TODO Auto-generated method stub
		int maxid = 0;
		try (PreparedStatement pst = con.prepareStatement("SELECT max(`rid`) as maxid FROM participantregistration")) {
			try (ResultSet rs = pst.executeQuery()) {
				while (rs.next()) {
					maxid = rs.getInt("maxid");
				}
			}
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return maxid;
	}

	public static boolean isAlreadyRegistered(int id, int eid, Connection conn) {
		String sql = "SELECT COUNT(*) FROM participantregistration WHERE id = ? AND eid = ?";
		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			ps.setInt(2, eid);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					int count = rs.getInt(1);
					return count > 0;
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			// Optionally handle exception or rethrow as unchecked
		}
		return false;
	}

	public static List<Integer> getRegisteredEventIdsForStudent(int studentId, Connection conn) {
		List<Integer> eventIds = new ArrayList<>();
		String sql = "SELECT eid FROM participantregistration WHERE id = ?";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, studentId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					eventIds.add(rs.getInt("eid"));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			// Optionally handle exception properly
		}
		return eventIds;
	}

}
