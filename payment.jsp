<%@ page import="java.io.*, java.sql.*" %>
<%@ page import="javax.servlet.*, javax.servlet.http.*" %>

<%
String JDBC_URL = "jdbc:oracle:thin:@localhost:1521:xe";
String JDBC_USER = "system";
String JDBC_PASSWORD = "9819";

Connection connection = null;
String message = "";

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    connection = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);

    if (request.getMethod().equals("POST")) {
        String number = request.getParameter("ac");
        String accname = request.getParameter("hol");
        String ad = request.getParameter("address");
        String ph = request.getParameter("phn");
        String qua = request.getParameter("quant");
        String productname = request.getParameter("productname");
        String amnt = request.getParameter("pay");

        if (productname != null) {
            String sql = "INSERT INTO payment (ac, hol, qua, productname, address, phn, pay) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement statement = connection.prepareStatement(sql);
            statement.setString(1, number);
            statement.setString(2, accname);
            statement.setString(3, qua);
            statement.setString(4, productname);
            statement.setString(5, ad);
            statement.setString(6, ph);
            statement.setString(7, amnt);
            statement.executeUpdate();
            statement.close();

            // Set the success message
            message = "Payment Successfully Done.";
        } else {
            message = "Error: One or more parameters are missing.";
        }
    }
} catch (ClassNotFoundException e) {
    e.printStackTrace();
    message = "Error: Oracle JDBC Driver not found.";
} catch (SQLException e) {
    e.printStackTrace();
    message = "Error: An unexpected error occurred.";
} finally {
    if (connection != null) {
        try {
            connection.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment sucessfull</title>
</head>
<body>
    <h1>Payment sucessfull</h1>
    <p><%= message %></p>
    
    <%-- Display JavaScript alert if message is "Payment Successfully Done" --%>
    <% if (message.equals("Payment Successfully Done.")) { %>
        <script>alert('Payment Successfully Done.')</script>
    <% } %>
</body>
</html>
