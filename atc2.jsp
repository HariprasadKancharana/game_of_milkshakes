<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<html>
<head>
    <title>Cart Details</title>
    <script src="jquery.js"></script>
    <style>
        table {
            border-collapse: collapse;
            width: 100%;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: center;
        }

        th {
            background-color: #f2f2f2;
            color: #333;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .buy-btn {
            background-color: #4285F4;
            border: none;
            color: white;
            padding: 8px 16px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            margin: 4px 2px;
            cursor: pointer;
            border-radius: 4px;
        }

        .buy-btn:hover {
            background-color: #2c5dba;
        }

        .remove-btn {
            background-color: #e53935;
            border: none;
            color: white;
            padding: 8px 16px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            margin: 4px 2px;
            cursor: pointer;
            border-radius: 4px;
        }

        .remove-btn:hover {
            background-color: #c62828;
        }
    
    </style>
</head>
<body>
  <%
    String c_name = (String) session.getAttribute("user");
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
      window.open("menu.jsp");
    }
  </script>
  

  <h2><CENTER>MY CART</CENTER></h2>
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
        <input type="number" id="quantity_<%= rs.getRow() %>" value="1" min="1" onchange="calculateTotal('<%= rs.getRow() %>,<%= price %>')">
      </td>
      <td>
        <input type="text" id="total_<%= rs.getRow() %>" value="<%= price %>" disabled>
      </td>
      <td>
    <input type="button" value="Buy" class="buy" data-rr="<%= rs.getString("item") %>" data-yy="">
       
      </td>
    </tr>
    <%
      }
      rs.close();
      pstmt.close();
      connection.close();
    } catch (SQLException e) {
      e.printStackTrace();
    } catch (ClassNotFoundException e) {
      e.printStackTrace();
    }
    %>
  </table>

  <form id="removeForm" method="post" action="RemoveItem.jsp">
    <input type="hidden" id="itemToRemove" name="itemToRemove">
  </form>

 <form id="f2" action="buy1.jsp" method="POST">
    <input type="hidden" id="t3" name="c" value="">
    <input type="hidden" id="price" name="amount" value=""> 
</form>
<script>
    function calculateTotal(index, price) {
      var quantityInput = document.getElementById("quantity_" + index);
      var totalInput = document.getElementById("total_" + index);
      var quantity = parseInt(quantityInput.value);
      var total = price * quantity;
      totalInput.value = total.toFixed(2); 
    }

    $(".remove-btn").click(function () {
      var itemToRemove = $(this).data('rr');
      $('#itemToRemove').val(itemToRemove);
      $('#removeForm').submit();
    });


  </script>
    <script>
    $(document).ready(function() {
        $(".buy").click(function () {
            var c = $(this).data('rr');
            var price = $(this).closest('tr').find('input[type=text]').val();
            $("#price").val(price); // Set the value of the hidden input field "price"
            $("#t3").val(c);
            $("#f2").submit();
        });
});
</script>

 </form>
</body>
</html>
