import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.util.*;
import java.sql.*;
public class contactus extends HttpServlet
{
	public void doPost(HttpServletRequest req,HttpServletResponse res)throws IOException,ServletException 
	{
		PrintWriter out=res.getWriter();
		String Uname=req.getParameter("r1");
		String email=req.getParameter("r2");
		String sub=req.getParameter("r3");
		String d= req.getParameter("r4");
        String Message=req.getParameter("r5");

        
	try
	{
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","9819");
		PreparedStatement pst=con.prepareStatement("insert into contactus values(?,?,?,?,?)");
		pst.setString(1,Uname);
		pst.setString(2,email);
		pst.setString(3,sub);
		pst.setString(4,d);
		pst.setString(5,Message);

		
		int i=pst.executeUpdate();
		if(i==1)
		{
			out.println("<script>alert('Your Message Sent Successfully! Thank you');</script>");
			RequestDispatcher rd=req.getRequestDispatcher("contact.html");
            rd.include(req,res);
		}
		else
		{
			out.println("<script>alert('Your Message not Sent Successfully! Thank you');</script>");
			RequestDispatcher rd=req.getRequestDispatcher("contact.html");
            rd.include(req,res);
		con.close();
	    }
	}
	catch(Exception e)
	{
		out.println(e);
	}
	}
}
