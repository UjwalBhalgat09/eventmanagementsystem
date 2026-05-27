package com.connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

	private static final String URL = "jdbc:mysql://localhost:3306/e_tickets";
	private static final String USERNAME = "root"; // Change if your DB uses another user
	private static final String PASSWORD = ""; // Set your DB password here
	private static final String DRIVER_CLASS = "com.mysql.jdbc.Driver";

	public static Connection getConnection() {
		Connection connection = null;
		try {
			Class.forName(DRIVER_CLASS);
			connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
		} catch (ClassNotFoundException e) {
			System.out.println("Database Driver not found: " + e.getMessage());
		} catch (SQLException e) {
			System.out.println("Database connection error: " + e.getMessage());
		}
		return connection;
	}
}
