<%@ page import="java.sql.*, java.io.*, javax.servlet.http.*" %>
<html>
<head>
    <title>Cart Details</title>
    <script src="jquery.js"></script>
        <style>
        body {
            font-family: Arial, sans-serif;
            background-repeat: no-repeat;
			  background-position: center;
			  background-size: cover;
			  overflow: hidden;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #f2f2f2;
            color: #333;
            text-align: left;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .quantity, .total {
            width: 60px;
            padding: 5px;
            border: 1px solid #ccc;
            border-radius: 3px;
            text-align: center;
        }

        .remove-btn, .buy {
            padding: 6px 10px;
            background-color: #4CAF50;
            color: #fff;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            text-align: center;
        }

        .remove-btn:hover, .buy:hover {
            background-color: #45a049;
        }

        .back-btn {
            padding: 6px 10px;
            background-color: #333;
            color: #fff;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            text-align: center;
            margin-bottom: 20px;
        }

        .back-btn:hover {
            background-color: #555;
        }
    </style>

</head>
<body background="cart.jpg">
<%
    String c_name = (String) session.getAttribute("user");
    String itemcost= (String) session.getAttribute("cc");
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
        String sql = "SELECT * FROM addtocart24 WHERE uname= ?";
        PreparedStatement pstmt = connection.prepareStatement(sql);
        pstmt.setString(1, c_name);
        ResultSet rs = pstmt.executeQuery();
%>
<script>
    function goBack() {
        window.open("menu.jsp", "_self");
    }
</script>
<button class="back-btn" onclick="goBack()">Back</button>

<h2><center>MY CART</center></h2>
<table>
    <tr>
        <th>Product-Name</th>
        <th>Price</th>
        <th>Quantity</th>
        <th>TotalPrice</th>
        <th>Action</th>
    </tr>
    <%
        while (rs.next()) {
            double price = rs.getDouble("PRICE");
    %>
    <tr>
        <td><%= rs.getString("ITEM") %></td>
        <td><%= price %></td>
        <td>
            <input type="number" class="quantity" value="1" min="1" data-price="<%= price %>">
        </td>
        <td>
            <input type="text" class="total" value="<%= price %>" disabled>
        </td>
        <td>
            <input type="button" value="Remove" class="remove-btn" data-item="<%= rs.getString("ITEM") %>">
            <input type="button" value="Buy" class="buy" data-item="<%= rs.getString("ITEM") %>" data-price="<%= price %>">
        </td>
    </tr>
    <%
        }
        rs.close();
        pstmt.close();
        connection.close();
    } catch (SQLException | ClassNotFoundException e) {
        e.printStackTrace();
    }
%>
</table>

<form id="removeForm" method="post" action="RemoveItem.jsp">
    <input type="hidden" id="itemToRemove" name="itemToRemove">
</form>

<form id="buyForm" action="orders.jsp" method="POST">
    <input type="hidden" id="itemName" name="itemName">
    <input type="hidden" id="itemQuantity" name="itemQuantity">
    <input type="hidden" id="totalCost" name="totalCost">
    <input type="hidden" id="itemcost" name="itemcost">
</form>

<script>
    $(document).ready(function() {
        $(".quantity").on('input', function() {
            var quantity = parseInt($(this).val());
            var price = parseFloat($(this).data('price'));
            var total = quantity * price;
            $(this).closest('tr').find('.total').val(total.toFixed(2));
        });

        $(".remove-btn").click(function () {
            var itemToRemove = $(this).data('item');
            $('#itemToRemove').val(itemToRemove);
            $('#removeForm').submit();
        });

        $(".buy").click(function () {
            var itemName = $(this).data('item');
            var itemRow = $(this).closest('tr');
            var itemQuantity = itemRow.find('.quantity').val();
            var totalCost = itemRow.find('.total').val();
            var itemCost = $(this).data('price'); // Get the item cost

            $('#itemName').val(itemName);
            $('#itemQuantity').val(itemQuantity);
            $('#totalCost').val(totalCost);
            $('#itemcost').val(itemCost); // Set the item cost

            $('#buyForm').submit();
        });
    });
</script>
</body>
</html>
