<%@ page import="java.sql.*" %>
<%
String u = request.getParameter("t2");
String v = request.getParameter("t4");
session.setAttribute("user", u);

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "9819");
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM login2");
    int f = 0;
    while (rs.next()) {
        if (u.equals(rs.getString(1)) && v.equals(rs.getString(2))) {
            f = 1;
            break;
        }
    }
    rs.close();
    st.close();
    con.close();
    
    if (f == 1) {
%>
        <script>
            
            alert('LOGIN SUCCESSFUL');
            window.location.href = "index1.jsp";
        </script>
<%
    } else {
%>
        <script>
        alert('SORRY!USERNAME OR PASSWORD NOT CORRECT');
        window.location.href = "bb.html";
        </script>
<%
    }
} catch (Exception e) {
    out.println(e);
}
%>
