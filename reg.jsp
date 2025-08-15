<%@page errorPage="one.jsp"%>
<%@page import ="java.sql.*"%>
<style>
  body {
    font-family: Arial, sans-serif;
    margin: 0; 
    background-repeat: no-repeat;
			  background-position: center;
			  background-size: cover;
  }

  table {
    width: 80%;
    margin: 0 auto;
    border-collapse: collapse;
    background-color: skyblue;
    backdrop-filter: blur(15px);
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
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

  h1 {
    text-align: center;
    font-family: Arial, sans-serif;
    color: blue;
    margin-top: 20px;
  }
</style>
<body  background="c.jpg">
<%
		   Class.forName("oracle.jdbc.driver.OracleDriver");
          Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","9819");
		   Statement st=con.createStatement();
		   ResultSet rs=st.executeQuery("select * from reg2");
		  
		   out.print("<style>td, th {padding:10px;}  h1 {text-align:center;font-family:arial;color:blue;}</style>");
			out.print("<h1>USER DETAILS</h1>");
			out.print("<br>");
			out.print("<table border='2' align='center'>");
			out.print("<tr><th> USERNAME</th><th>EMAIL </th><th>PASSWORD</th><th>CONFIRMPASSWORD</th><th>MOBILE</th></tr>");
			while(rs.next())
				{
				out.print("<tr>");
				out.print("<td>"+rs.getString(1)+"</td>");
				out.print("<td>"+rs.getString(2)+"</td>");
				out.print("<td>"+rs.getString(3)+"</td>");
				out.print("<td>"+rs.getString(4)+"</td>");
				out.print("<td>"+rs.getString(5)+"</td>");
				out.print("</tr>");
			}
			out.print("</table>");
			out.print("</body>");
		%>
</body>