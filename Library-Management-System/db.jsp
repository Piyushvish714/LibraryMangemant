<%@ page import="java.sql.*" %>
<%
    String jdbcURL = "jdbc:mysql://localhost:3306/librarydb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String dbUser = "root";   // <-- your MySQL username
    String dbPass = "Piyush123";   // <-- your MySQL password

    Connection conn = null;
    try {
        // Load driver class
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Try connection
        conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);
        // Optional debug (remove later):
        // out.println("DB CONNECTED SUCCESSFULLY<br>");
    } catch (Exception e) {
        out.println("<h3 style='color:red'>DB connection error: " + e.getMessage() + "</h3>");
    }
%>
