<%@ page import="java.sql.*, java.io.*, javax.servlet.http.*" %>
<html>
<head>
    <title>Buy Item</title>
    <style>
        /* CSS styles for table formatting */
        .container {
            margin: auto;
           margin-top:10%;
            width: 50%;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #f9f9f9;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            padding: 8px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #f2f2f2;
        }

        h1 {
            color: red;
            text-align: center;
        }

        h3 {
            color: blue;
        }

        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
        }

        button a {
            color: white;
            text-decoration: none;
        }

        button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body background="order.jpg">
<div class="container">
<%
try {
    String itemName = request.getParameter("itemName");
    if (itemName == null || itemName.isEmpty()) {
        itemName = ""; // Set a default value if parameter is null or empty
    }

    double itemPrice = 0.0; // Default value if parameter is null
    String priceParam = request.getParameter("totalCost");
    if (priceParam != null && !priceParam.isEmpty()) {
        try {
            itemPrice = Double.parseDouble(priceParam);
        } catch (NumberFormatException e) {
            out.println("<h1>Error processing item price: " + e.getMessage() + "</h1>");
        }
    }

    int itemQuantity = 0; // Default value if parameter is null
    String quantityParam = request.getParameter("itemQuantity");
    if (quantityParam != null && !quantityParam.isEmpty()) {
        try {
            itemQuantity = Integer.parseInt(quantityParam);
        } catch (NumberFormatException e) {
            out.println("<h1>Error processing item quantity: " + e.getMessage() + "</h1>");
        }
    }

    double totalCost = 0.0; // Default value if parameter is null
    String totalParam = request.getParameter("totalCost");
    if (totalParam != null && !totalParam.isEmpty()) {
        try {
            totalCost = Double.parseDouble(totalParam);
        } catch (NumberFormatException e) {
            out.println("<h1>Error processing total cost: " + e.getMessage() + "</h1>");
        }
    }

    String username = (String) session.getAttribute("user");

    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");

    PreparedStatement pt = con.prepareStatement("INSERT INTO orders (itemName,itemQuantity, totalCost, username) VALUES (?, ?, ?, ?)");
    pt.setString(1, itemName); 
    pt.setInt(2, itemQuantity);
    pt.setDouble(3, totalCost);
    pt.setString(4, username);

    int rowsAffected = pt.executeUpdate();
    if (rowsAffected > 0) {
%>
    <h1>Thank you for your purchase!</h1>
    <table>
        <tr>
            <th>Item:</th>
            <td><%= itemName %></td>
        </tr>
        <tr>
            <th>Quantity:</th>
            <td><%= itemQuantity %></td>
        </tr>
        <tr>
            <th>Price:</th>
            <td>$<%= totalCost %></td>
        </tr>
    </table>
    <div style="text-align:center;">
        <button><a href="atc1.jsp">CARTPAGE</a></button>
    </div>
<%
    } else {
%>
    <h1>Failed to complete the purchase. Please try again later.</h1>
<%
    }
    con.close();
} catch(Exception e) {
    out.println("<h1>Error processing the purchase: " + e.getMessage() + "</h1>");
}
%>
</div>
</body>
</html>
