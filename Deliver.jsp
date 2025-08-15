<%@ page import="java.sql.*"%>
<%@ page import="java.sql.*"%>
<%
    String na = request.getParameter("t4");
    String item = request.getParameter("t1");
    String qua = request.getParameter("t2");
    String tot = request.getParameter("t3");
    String sta = request.getParameter("t6");
    int i = 0; 



    response.setContentType("text/html");
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
        
        // Validate and handle empty or null values
        if (qua == null || tot == null || qua.isEmpty() || tot.isEmpty()) {
            throw new IllegalArgumentException("Quantity and Total Cost must be provided.");
        }
        
       
        
        // Inserting into deliver table
        PreparedStatement pt = con.prepareStatement("insert into deliver values(?,?,?,?,?)");
        pt.setString(1, na);
        pt.setString(2, item);
        pt.setString(3, sta); 
        pt.setString(4, tot); 
        pt.setString(5, qua);
        pt.executeUpdate();
        
        // Display alert message after successful database operations
        out.println("<script>alert('Database operations completed successfully');window.location.href = 'admincart.jsp';</script>");
    } catch(Exception e) {
        // Display detailed error message
        out.println("Error: " + e.getMessage());
        e.printStackTrace();
    }
%>
