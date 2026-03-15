package com.exemplo.util;

import java.sql.*;

public class ConexaoDB {
    
	private static final String URL = "jdbc:sqlserver://localhost:1433;databaseName=atividade_lab_bd_15_03_2026;encrypt=false;trustServerCertificate=true";
    private static final String USUARIO = "renan"; 
    private static final String SENHA = "123"; 
    
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            return DriverManager.getConnection(URL, USUARIO, SENHA);
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver JDBC não encontrado", e);
        }
    }
    
    public static void close(Connection conn, Statement stmt, ResultSet rs) {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (stmt != null) stmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
}