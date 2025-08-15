<%@ page import="java.sql.*"%>

<%
            String ff=request.getParameter("t1");
            String cc=request.getParameter("t2");
            response.setContentType("text/html");
        try
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","9819");
           PreparedStatement pt=con.prepareStatement("insert into cart values(?,?)");
           pt.setString(1,ff);
           pt.setString(2,cc);
            int flag=pt.executeUpdate();
            if(flag==1){
                con.commit();
                con.close();
                out.println("added to cart");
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