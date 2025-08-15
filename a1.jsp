<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%
            String ff=request.getParameter("t1");
            String cc=request.getParameter("t2");
            String c_name=(String) session.getAttribute("user");
            response.setContentType("text/html");
        try
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","9819");
           PreparedStatement pt=con.prepareStatement("insert into addtocart24 values(?,?,?)");
           pt.setString(1,ff);
           pt.setString(2,cc);
           pt.setString(3,c_name);
            int flag=pt.executeUpdate();
            if(flag==1){%>
                <script>
                    alert('SUCESSFULLY ADDED YOUR PRODUCT INTO CART');
                setTimeout(function() {
                    // Redirect to the specified page after the delay
                    
                    window.location.href = 'menu.jsp';
                }) </script>
                <%con.close();
            }
         else{
            out.println("error");
         }
        }
        catch(Exception e)
        {
            out.println(e);
            }
            %>