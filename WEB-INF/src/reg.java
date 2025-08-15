import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class reg extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        PrintWriter out = res.getWriter();

        String uname = req.getParameter("t1");
        String email = req.getParameter("t3");
        String password = req.getParameter("t4");
        String confirm = req.getParameter("t5");
        Long mobile = Long.parseLong(req.getParameter("t6"));

        res.setContentType("text/html");
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection c1 = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
            PreparedStatement pst = c1.prepareStatement("insert into reg2 values(?,?,?,?,?)");
            PreparedStatement pst1 = c1.prepareStatement("insert into login2 values(?,?)");

            pst.setString(1, uname);
            pst.setString(2, email);
            pst.setString(3, password);
            pst.setString(4, confirm);
            pst.setLong(5, mobile);
             HttpSession session = req.getSession();
                session.setAttribute("uname",uname);
                session.setAttribute("email",email);
                session.setAttribute("phone",password);
                session.setAttribute("address",confirm);
                session.setAttribute("pincode",mobile);

            pst1.setString(1, uname);
            pst1.setString(2, password);

            int i = pst.executeUpdate();
            int I = pst1.executeUpdate();
            if (i == 1) {
                out.println("<script>alert('Register successful'); window.location.href='bb.html';</script>");
            } else {
                out.println("<script>alert('Register not successful'); window.location.href='register.html';</script>");
            }
        } catch (Exception e) {
            out.println(e);
        }
    }
}
