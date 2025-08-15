<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% 
String name = (String) session.getAttribute("user");
%>

<%
    Connection connection = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");

        String sql = "SELECT * FROM payment WHERE hol=?";
        pstmt = connection.prepareStatement(sql);
        pstmt.setString(1, name);
        rs = pstmt.executeQuery();
%>
<!DOCTYPE html>
<html>
    <head>
        <title>ordered Details</title>
    </head>
    <body>
        <center>
            <h2>Ordered Details:</h2>
            <table border='1'>
                <tr>
                    <th>ACCOUNT-NUMBER</th>
                    <th>HOLDER-NAME</th>
                    <th>QUANTITY</th>
                    <th>PRO-NAME</th>
                    <th>PAY</th>
                </tr>
<%
        while (rs.next()) {
%>
                <tr>
                    <td><%= rs.getString("ac") %></td>
                    <td><%= rs.getString("hol") %></td>
                    <td><%= rs.getString("qua") %></td>
                      <td><%= rs.getString("pay") %></td>
                    <td><%= rs.getString("productName") %></td>
                  
                </tr>
<%
        }
%>
            </table>
        </center>
    </body>
</html>
<%
    } catch (ClassNotFoundException | SQLException e) {
        throw new ServletException(e);
    } finally {
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (connection != null) connection.close();
        } catch (SQLException e) {
            e.printStackTrace();
            }
    }
%>