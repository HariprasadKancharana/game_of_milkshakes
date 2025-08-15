<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.Statement, java.sql.ResultSet, java.sql.SQLException" %>
<html>
<head>
<script src="jquery.js"></script>
    <title>Database Table</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
             background-repeat: no-repeat;
			  background-position: center;
			  background-size: cover;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            max-width: 800px;
            margin: 20px auto;
            background-color: #fff;
            border: 2px solid #333;
            border-radius: 5px;
        }

        th, td {
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #333;
            color: #fff;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background-color: SKYBLUE;
        }

        tr:hover {
            background-color: #ddd;
        }

        .confirmButton, .cancelButton {
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            transition: background-color 0.3s;
            outline: none;
        }

        .confirmButton {
            background-color: #4CAF50;
            color: white;
        }

        .cancelButton {
            background-color: #f44336;
            color: white;
        }

        .confirmButton:hover, .cancelButton:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body background="d.jpg">
   <table border="1">
        <thead>
            <tr>
                <th>USER NAME</th>
                <th>ITEM NAME</th>
                <th>QUANTITY</th>
                <th>TOTAL COST</th>
                <th>ACCEPT</th>
                <th>REJECT</th>
            </tr>
        </thead>
        <tbody>
    <% 
        Connection con = null;
        Statement st = null;
        ResultSet rs = null;
        
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
            st = con.createStatement();
        
            rs = st.executeQuery("SELECT * FROM orders");
            while (rs.next()) { %>
                <tr>
                    <td><%= rs.getString(4) %></td>
                    <td><%= rs.getString(1) %></td>
                    <td><%= rs.getString(2) %></td>
                    <td><%= rs.getString(3) %></td>
                    <td>
                        <input type="button" value="Confirm" class="confirmButton bts" data-r1="<%=rs.getString(1)%>" data-r2="<%=rs.getString(2)%>" data-r3="<%=rs.getString(3)%>" data-r4="<%=rs.getString(4)%>"  data-r6="Accepted">
                    </td>
                    <td>
                        <input type="button" value="Reject" class="cancelButton bts" data-r1="<%=rs.getString(1)%>" data-r2="<%=rs.getString(2)%>" data-r3="<%=rs.getString(3)%>" data-r4="<%=rs.getString(4)%>"  data-r6="Rejected">
                    </td>
                </tr>
            <% 
            
            }
         }
         catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (st != null) st.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>
    </tbody>
  </table>
  <form id="f1" action="Deliver.jsp" method="POST">
    <input type="hidden" id="s1" name="t1" value="">
    <input type="hidden" id="s2" name="t2" value="">
    <input type="hidden" id="s3" name="t3" value="">
    <input type="hidden" id="s4" name="t4" value="">
    <input type="hidden" id="s5" name="t5" value="">
    <input type="hidden" id="s6" name="t6" value="">
  </form> 
  <script>
    $(".bts").click(function(e) {
        var r1 = $(this).data('r1');
        var r2 = $(this).data('r2');
        var r3 = $(this).data('r3');
        var r4 = $(this).data('r4');
        var r5=$(this).data('r5');
        var r6=$(this).data('r6');
        $('#s1').val(r1); 
        $('#s2').val(r2); 
        $('#s3').val(r3); 
        $('#s4').val(r4);  
        $('#s5').val(r5);  
        $('#s6').val(r6);
        $("#f1").submit(); 
    });
  </script>
</body>
</html>
