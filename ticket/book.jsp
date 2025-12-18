<%@ page import="java.sql.*" %>
<html>
<body>

<%
String n = request.getParameter("name");
String s = request.getParameter("from");
String d = request.getParameter("to");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/testdb",
    "root",
    "root"
);

PreparedStatement ps =
    con.prepareStatement(
        "INSERT INTO tickets VALUES (?, ?, ?)"
    );

ps.setString(1, n);
ps.setString(2, s);
ps.setString(3, d);

ps.executeUpdate();

out.println("<h2>Ticket Booked Successfully </h2>");

con.close();
%>

</body>
</html>
