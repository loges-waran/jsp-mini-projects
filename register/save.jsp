<%@ page import="java.sql.*" %>
<html>
<body>

<%
String u = request.getParameter("user");
String p = request.getParameter("pass");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/testdb",
    "root",
    "root"
);

PreparedStatement ps =
    con.prepareStatement("INSERT INTO users VALUES (?, ?)");

ps.setString(1, u);
ps.setString(2, p);
ps.executeUpdate();

out.println("<h2>Registration Successful 😊</h2>");

con.close();
%>

</body>
</html>

