<%@ page import="jakarta.servlet.http.Cookie" %>
<html>
<body>

<%
String name = null;
Cookie[] cookies = request.getCookies();

if (cookies != null) {
    for (Cookie c : cookies) {
        if (c.getName().equals("username")) {
            name = c.getValue();
        }
    }
}

if ("POST".equalsIgnoreCase(request.getMethod())) {
    String user = request.getParameter("username");
    Cookie c = new Cookie("username", user);
    c.setMaxAge(60 * 60); // 1 hour
    response.addCookie(c);
    response.sendRedirect("index.jsp");
    return;
}

if (name == null) {
%>

<form method="post">
    Enter Name: <input name="username">
    <input type="submit" value="Save">
</form>

<%
} else {
%>

<h2>Welcome back, <%= name %> </h2>

<%
}
%>

</body>
</html>

