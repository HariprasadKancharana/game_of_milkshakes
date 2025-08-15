<%@ page import="java.sql.*, java.io.*, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forgot Password</title>
  <style>
body {
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;  
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            overflow: hidden;
            
    }


        #login-container {
            margin-top:50%;
            margin-left:20%;
            box-sizing: border-box;
            box-shadow: 10px 10px 10px 10px red;
            padding: 20px;
            border-radius: 1cm;
            max-width: 100%;
            max-height: 60%;
            width: 100%;
        }
        h2 {
            color:#fff;
        }
        label {
            display: block;
            margin-bottom: 8px;
            color:navajowhite;
            text-align: left;
        }
        input {
            width: 100%;
            padding: 8px;
            margin-bottom: 16px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size:20px;
        }
        button {
            background-color: #4caf50;
            color: #fff;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
       button:hover{
        font-size: 20px;
       }
    a{
        text-decoration: none;
        font-size: 20px;
        color: rgb(232, 57, 200);
    }
    p{
        color: rgb(255, 255, 255);
        font-size: 20px;
    }
    h3{
        position:absolute;
        top:10px;
        color:white;
        font-size: 60px;
       
    }

</style>
</head>
<body  background="forgot.jpg" >

<div class="container">

<%
    // Check if the form has been submitted
    if (request.getMethod().equals("POST")) {
        String userEmail = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (!newPassword.equals(confirmPassword)) {
            out.println("<p class='error'>Passwords do not match. Please try again.</p>");
        } else {
            try {
                // Connect to the database
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");

                // Update the password in the database
                String updateQuery = "UPDATE login2 SET password = ? WHERE uname = ?";
                PreparedStatement statement = con.prepareStatement(updateQuery);
                statement.setString(1, newPassword);
                statement.setString(2, userEmail);
                int rowsAffected = statement.executeUpdate();

                if (rowsAffected > 0) {
                    out.println("<p class='message'>Password successfully changed!</p>");
                } else {
                    out.println("<p class='error'>Failed to update password. Please try again.</p>");
                }

                // Close resources
                statement.close();
                con.close();
            } catch (Exception e) {
                out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
            }
        }
    }
%>
<div id="login-container">
<h2>Forgot Password</h2>
<form method="post" >
    <label for="email">Username:</label>
    <input type="text" id="email" name="email" required><br>

    <label for="newPassword">New Password:</label>
    <input type="password" id="newPassword" name="newPassword" required><br>

    <label for="confirmPassword">Confirm Password:</label>
    <input type="password" id="confirmPassword" name="confirmPassword" required><br>

    <input type="submit" value="Reset Password">

</form>
</div>
</div>

</body>
</html>
