<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String itemName = request.getParameter("itemToRemove");

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
        
        PreparedStatement ps = con.prepareStatement("DELETE FROM addtocart24 WHERE UNAME = ? AND ITEM = ?");
        ps.setString(1, (String) session.getAttribute("user"));
        ps.setString(2, itemName);
        
        int rowsAffected = ps.executeUpdate();
        
        con.close();
        
        if(rowsAffected == 1){
            // Redirect back to the cart page after successful removal
            response.sendRedirect("atc1.jsp");
        } else {
            response.sendRedirect("atc1.jsp?error=item_not_found");
        }
    } catch (Exception e) {
       
        e.printStackTrace();
        
        // Display a user-friendly error message
        out.println("An error occurred while deleting the record");
        out.println(e);
    }
%>
