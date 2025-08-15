<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
       <style>
        	 body {
            font-family: Arial, sans-serif;
            background-color: pink;
            padding: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        table {
            width: 80%;
            margin: 0 auto;
            border-collapse: collapse;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            background-color: #fff;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #007bff;
            color: #fff;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        caption {
            caption-side: top;
            margin-bottom: 10px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
               <table border='1'>
            <caption>List of Orders</caption>
            <tr>
                <th>ACCOUNT NUMBER</th>
                <th>HOLDER NAME</th>
                <th>ADDRESS</th>
                <th>Phone Number</th>
                <th>QUANTITY</th>
                <th>PRODUCT NAME</th>
                <th>Price</th>  
                                                           
            </tr>
            <% 
                Connection connection = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");

                    String sql = "SELECT * FROM payment";
                    pstmt = connection.prepareStatement(sql);
                    rs = pstmt.executeQuery();

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("ac") %></td>
                <td><%= rs.getString("hol") %></td>
                <td><%= rs.getString("address") %></td>
                <td><%= rs.getString("phn") %></td>
                <td><%= rs.getString("qua") %></td>
                <td><%= rs.getString("productname") %></td>
                <td><%= rs.getString("pay") %></td>
            </tr>
            <% 
                    }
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
        </table>
    </div>
</body>
</html>