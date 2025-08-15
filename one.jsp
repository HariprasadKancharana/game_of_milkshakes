<%@ page isErrorPage="true" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>

<%
  // Get the exception object from the implicit exception object
  Throwable throwable = (Throwable) request.getAttribute("javax.servlet.error.exception");
  
  // Print the exception stack trace
  StringWriter sw = new StringWriter();
  PrintWriter pw = new PrintWriter(sw);
  throwable.printStackTrace(pw);
  String exceptionStackTrace = sw.toString();
%>

<html>
<head>
    <title>Error Page</title>
</head>
<body>

<h1>Error Encountered</h1>

<p>The following error occurred:</p>
<pre><%= exceptionStackTrace %></pre>

</body>
</html>
