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

@WebServlet("/change_password")
public class forgot extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userEmail = request.getParameter("useremail");
        String newPassword = request.getParameter("newpassword");
        String confirmPassword = request.getParameter("confirmpassword");

        if (!newPassword.equals(confirmPassword)) {
            showErrorPage(response, "New password and confirm password do not match.");
            return;
        }

        String jdbcUrl = "jdbc:oracle:thin:@localhost:1521:xe";
        String dbUsername = "system";
        String dbPassword = "9819";

        try (Connection connection = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword)) {
            String updateQuery = "UPDATE reg2 SET password = ? WHERE uname = ?";
            try (PreparedStatement statement = connection.prepareStatement(updateQuery)) {
                statement.setString(1, newPassword);
                statement.setString(2, userEmail);
                int rowsAffected = statement.executeUpdate();
                if (rowsAffected > 0) {
                    showSuccessPage(response, "Password successfully changed!. Please wait...");
                    return;
                } else {
                    showErrorPage(response, "Error updating password.");
                    return;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            showErrorPage(response, "Database error: " + e.getMessage());
        }
    }

    private void showErrorPage(HttpServletResponse response, String errorMessage) throws IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<html><body><h2>Error: " + errorMessage + "</h2></body></html>");
    }

    private void showSuccessPage(HttpServletResponse response, String successMessage) throws IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<html><body><h2>" + successMessage + "</h2></body></html>");
    }
}
