<%@ page import="javax.servlet.http.*, java.io.*" %>

<%
   
    HttpSession s = request.getSession(false);
    if (s != null) {
        s.invalidate();
    }

    
    response.sendRedirect("index.html");
%>
