<%@page errorPage="one.jsp"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Details</title>

          <style>
   
    body {
      font-family: Arial, sans-serif;
      margin: 0; 
      background-repeat: no-repeat;
			  background-position: center;
			  background-size: cover;
			  overflow: hidden;
    }

   
    .container {
      width: 80%;
      margin: 0 auto; 
    }

    
    header {
      background-color: #3498db; 
      color: #fff;
      padding: 20px;
    }

    h1 {
      text-align: center;
      margin-bottom: 0;
    }

    
    table {
      width: 100%; 
      border-collapse: collapse; 
      background-color: skyblue; 
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      margin-top: 20px;
    }

    th, td {
      padding: 10px;
      text-align: left;
      border: 1px solid #ddd;
    }

    th {
      background-color: #007bff; 
      color: #fff; 
    }

    tr:nth-child(even) {
      background-color: #f2f2f2;
    }
  </style>
  
</head>
<body background="B.JPG">
    <h1>Contact Details</h1>
    <table border='1' align='center'>
        <tr>
            <th>NAME</th>
            <th>EMAIL</th>
            <th>SUBJECT</th>
            <th>MESSAGE</th>
        </tr>
        <%  
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "9819");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("select * from contactus");

            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getString(1) %></td>
            <td><%= rs.getString(2) %></td>
            <td><%= rs.getString(3) %></td>
            <td><%= rs.getString(5) %></td>
        </tr>
        <%  
            }
            rs.close();
            st.close();
            con.close();
        %>
    </table>
</body>
</html>