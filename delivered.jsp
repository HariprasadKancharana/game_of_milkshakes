<%@ page import="java.util.ArrayList"%>
<%@ page import="java.io.*"%>
<%@ page import="javax.servlet.*"%>
<%@ page import="javax.servlet.http.*"%>
<%@ page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<script src="jquery.js"></script>
<style>
    body{
        background-repeat: no-repeat;
        background-size: cover;
    }
table,tr,td {
   
    padding: 20px;
}
table {
    margin-left: 10%;
}
.bt,.bts:hover {
    color: white;
    background-color: black;
    font-size:20px;
}
.bt:hover,.bts {
    color:balck;
    background-color:white;
    font-size: 20px;
}
.n1 {
    width: 50px;
}
a{
    color:black;
    background-color:white;
    font: size 40px;
        }
.bts,.bt{
    border-radius:20px;
}
body{
    background-image:url("bb.jpg");
}
</style>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cart</title>
</head>
<body>
    <center><h2><u> Myordered</h2></u></center>
<a href="a1.jsp">Home</a>
<% String na=(String)session.getAttribute("user");%>


    <table>
    <tr><td><u>Item_Name</u></td><td><u>Cost</u></td><td></td><td><u>Quantity</u></td><td></td><td></td><td></td></tr>

<%
try {
    String nam=(String)session.getAttribute("name");
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM delivered where name='"+nam+"'");

    int i = 1;
    while (rs.next()) {
%>    
<tr><td><%=rs.getString(1)%></td><td id="td<%=i%>"><%=rs.getInt(2)%></td>
<td id="td<%=i%>"><%=rs.getInt(3)%></td>
<td id="td<%=i%>"><%=rs.getString(4)%></td>
<td>delivered</td>


</tr>
<%
    i++;
}
con.close();
} catch(Exception e) {
    out.println(e);
}
finally {
    
}

%>
</table>

<form id="f1" action="Deliver.jsp" method="POST">
<input type="hidden" id="s1" name="t1" value="">
<input type="hidden" id="s2" name="t2" value="">
<input type="hidden" id="s3" name="t3" value="">
<input type="hidden" id="s4" name="t4" value="">
<input type="hidden" id="s5" name="t5" value="">
</form> 
<script>


  $(".bts").click(function(e) {

        var r1 = $(this).data('r1');
        var r2 = $(this).data('r2');
        var r3 = $(this).data('r3');
        var r4 = $(this).data('r4');
        var r5=$(this).data('r5');
        $('#s1').val(r1); 
        $('#s2').val(r2); 
        $('#s3').val(r3); 
        $('#s4').val(r4);  
        $('#s5').val(r5);  
        $("#f1").submit(); 
    });

</script>
</body>
</html>
