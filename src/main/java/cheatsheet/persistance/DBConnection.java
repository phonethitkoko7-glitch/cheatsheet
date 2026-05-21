package cheatsheet.persistance;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	static Connection con=null;//static object
	public static Connection getConnection() {//static method
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			String db="jdbc:mysql://localhost:3306/cheatsheet";
			String user="root";
			String password="12345";
			
			
			con=DriverManager.getConnection(db,user,password);
			System.out.println("Database connection is Ok....");
			
		}catch(ClassNotFoundException e) {
			System.out.println("Jdbc Driver not found");
		}catch(SQLException e) {
			System.out.println("Database connection fail: "+e);
		}
		return con;
	}
}
