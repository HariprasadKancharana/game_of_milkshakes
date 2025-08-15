<%@ page import="java.io.*, java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.*, javax.servlet.http.*" %>

<%


    String item_name = request.getParameter("t1");
    String price = request.getParameter("t2");

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection c1 = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
        PreparedStatement pst = c1.prepareStatement("insert into menu values(?,?)");

        pst.setString(1, item_name);
        pst.setString(2, price);

        int i = pst.executeUpdate();
        if (i == 1) {
            out.println("<script>alert('add item successful'); window.location.href='ADDITEM.JSP';</script>");
        } else {
            out.println("<script>alert('add item not successful'); window.location.href='ADDITEM.JSP';</script>");
        }
    } catch (Exception e) {
        out.println(e);
    }
%>
