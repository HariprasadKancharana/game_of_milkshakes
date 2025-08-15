<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*" %>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1">
<% 
    String l = (String) session.getAttribute("user"); 
%>
<font size="5" color="white" style="backdrop-filter: blur(8px); background-color: rgba(0,0,0,0.5);">Welcome: <%= l %></font>

<style>
body{
    background-repeat: no-repeat;
    background-size: cover;
}
h1{
    font-size: 70px;
   margin-top: 20%;
   color:white;
   background-color: rgba(0,0,0,0.5);
   text-align: center;
   margin-bottom: 3px;
}
div{
    color: white;
    background-color:rgba(29, 26, 26, 0.541);
    top: 7%;
}
ul,li{
    float: left;
}
li{
    font-size: 20px;
    margin-left:75px;
    margin-right: 10px;
}
ul{
    list-style: none;
}
.menu{
    position: fixed;
}
h2{
    color:red;
    background-color: rgba(0,0,0,0.5);
    text-align: center;
    font-style: italic;
    font-size: 30px;
    margin-top: 2px;
}
</style>
</head>
<body background="shop.png" >
</body>
<h1>GAME OF MILKSHAKES</h1>
<h2>*KEEP CALM AND DRINK MILKSHAKE*</h2>
<div class="menu">
<ul>
    <li><img src="logo.jpg" style="height: 30px;width: 30px;"></li>
    <a href="index1.jsp" style="text-decoration: none; color: white;"><li>HOME</li></a>
    <a href="menu.jsp" style="text-decoration: none;color: white;" ><li>MENU</li></a>
    <a href="atc1.jsp" style="text-decoration: none; color: white;"><li>CART PAGE</li></a>
    <a href="myorders.jsp" style="text-decoration: none; color: white;"><li>MY ORDERS</li></a>
    <a href="about.html" style="text-decoration: none;color: white;"><li>ABOUT US</li></a>
    <a href="contact.html" style="text-decoration: none;color: white;"><li>CONTACT US</li></a>
   <a href="logout.jsp" style="text-decoration: none; color: white;"><li>LOGOUT</li>
      <a href="#" ><li><img src="inlo.png" style="height: 30px;width: 30px;"></li></a>
</ul>
</div>
</html>