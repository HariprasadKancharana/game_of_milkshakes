<%@ page import="java.sql.*, javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image:url('a.jpg');
            background-repeat: no-repeat;
			  background-size: cover;
			  overflow: hidden;
        }

        .container {
            max-width: 800px;
            margin: 20px auto;
            margin-top:10%;
            padding: 20px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            color: #333;
        }

        .orders-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .orders-table th, .orders-table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .orders-table th {
            background-color: #f9f9f9;
            font-weight: bold;
        }

        .orders-table tbody tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .orders-table tbody tr:hover {
            background-color: #e0e0e0;
        }

        .orders-table tbody td {
            padding: 12px;
        }

        .orders-table tbody td:nth-child(3), .orders-table tbody td:nth-child(4) {
            text-align: right;
        }

        .orders-table tbody td:last-child {
            text-transform: capitalize;
        }
    </style>
    <script src="jquery.js"></script>
</head>
<body>
    <div class="container">
        <h1>My Orders</h1>
        <table class="orders-table">
            <thead>
                <tr>
                    <th style="background-color: #ffcccc;">Item Name</th>
                    <th style="background-color: #ff9999;">Quantity</th>
                    <th style="background-color: #ff6666;">Total Cost</th>
                    <th style="background-color: #ff3333;">Status</th>
                </tr>
            </thead>
            <tbody>
                <% 
                try {
                    // Establish database connection    
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
                    
                    // Retrieve username from session
                    String username = (String) session.getAttribute("user");
                    
                    // Query database for orders
                    if(username != null && !username.isEmpty()) {
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM deliver WHERE name = ?");
                        ps.setString(1, username);
                        ResultSet rs = ps.executeQuery();

                        // Display orders in table rows
                        while (rs.next()) {
                %>
                           <tr>
                               <td><%= rs.getString("ITEM") %></td>
                               <td><%= rs.getString("QUANTITY") %></td>
                               <td><%= rs.getString("TOTALCOST") %></td>
                               <td><%= rs.getString("STATUS") %></td>
                           </tr>
                <% 
                        }
                        rs.close();
                        ps.close();
                    }
                    con.close();
                } catch (Exception e) {
                    out.println(e);
                }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
