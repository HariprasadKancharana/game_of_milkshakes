<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.Statement, java.sql.ResultSet, java.sql.SQLException" %>
<html>
<head>
<script src="jquery.js"></script>
    <title>Database Table</title>
    <style>
        .confirmButton {
            background-color: CYAN; 
            color: BLACK; 
            border: none;
            padding: 5px 10px;
            border-radius: 3px;
            cursor: pointer;
        }
        .confirmButton:hover {
            background-color: BLACK; 
            color: CYAN;
        }
        .cancelButton {
            background-color: GREEN; 
            color: WHITE; 
            border: none;
            padding: 5px 10px;
            border-radius: 3px;
            cursor: pointer;
        }
        .cancelButton:hover {
            background-color: RED; 
            color: WHITE;
        }
    </style>



</head>
<body>
    <table border="3" color="RED" id="mm">
        <thead>
            <tr>
            
                <th><font color="red">ITEM NAME</font></th>
                <th><font color="red">COST</font></th>
                <th><font color="red">QUANTITY</font></th>
                <th><font color="red">TOTAL COST</font></th>
                <th><font color="red">USER NAME</font></th>
                <th><font color="red">ACCEPT</font></th>
                <th><font color="red">REJECT</font></th>
            </tr>
        </thead>
        <tbody>
    <% 
        Connection con = null;
        Statement st = null;
        ResultSet rs = null;
        
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9849");
            st = con.createStatement();
            int i=1;
            rs = st.executeQuery("SELECT * FROM orders");
            
            while (rs.next()) { %>
                <tr>
               
                    <td><%= rs.getString(1) %></td>
                    <td><%= rs.getString(2) %></td>
                    <td><%= rs.getString(3) %></td>
                    <td><%= rs.getString(4) %></td>
                    <td><%= rs.getString(5) %></td>
                    <td><input id="bts<%=i%>" type="button" value="Confirm" class="bts" data-r1="<%=rs.getString(1)%>" data-r2="<%=rs.getString(2)%>" data-r3="<%=rs.getString(3)%>" data-r4="<%=rs.getString(4)%>" data-r5="<%=rs.getString(5)%>" data-r6="Accepted"></td>
             <td><input id="bts<%=i%>" type="button" value="Reject" class="bts" data-r1="<%=rs.getString(1)%>" data-r2="<%=rs.getString(2)%>" data-r3="<%=rs.getString(3)%>" data-r4="<%=rs.getString(4)%>" data-r5="<%=rs.getString(5)%>" data-r6="Rejected"></td>


                </tr>
            <% 
            i++;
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
