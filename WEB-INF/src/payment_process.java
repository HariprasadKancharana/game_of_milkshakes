import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/process_payment")
public class payment_process extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String JDBC_URL = "jdbc:oracle:thin:@localhost:1521:xe";
    private static final String JDBC_USER = "system";
    private static final String JDBC_PASSWORD = "9819";

    private Connection connection;

    public void init() throws ServletException {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            connection = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String number = request.getParameter("ac");
        String accname = request.getParameter("hol");
        String qua = request.getParameter("quant");
        String productname = request.getParameter("productname");
        String amnt = request.getParameter("pay");

        // Check if any parameter is null before proceeding
        if (number != null && accname != null && qua != null && productname != null && amnt != null) {
            try {
                String sql = "INSERT INTO payment (ac,hol,qua,productname,pay) VALUES (?,?,?,?,?)";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setString(1, number);
                statement.setString(2, accname);
                statement.setString(3, qua);
                statement.setString(4, productname);
                statement.setString(5, amnt);
                statement.executeUpdate();
                statement.close();
                response.getWriter().println("<html><body><h3>Payment Successfully Done.</h3></body></html>");

                response.getWriter().println("<script>");
                response.getWriter().println("{ window.location.href = 'menu.jsp'};");
                response.getWriter().println("</script>");
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        } else {
            // Handle case where one or more parameters are null
            response.getWriter().println("<script>alert('Error: One or more parameters are missing');</script>");
        }
    }

    public void destroy() {
        try {
            if (connection != null) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
