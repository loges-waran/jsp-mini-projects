<%@ page import="java.sql.*" %>
<html>
<body>

<%
int id = Integer.parseInt(request.getParameter("id"));
String n = request.getParameter("name");
String s = request.getParameter("status");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/testdb",
    "root",
    "root"
);

PreparedStatement ps =
    con.prepareStatement(
        "INSERT INTO attendance VALUES (?, ?, ?)"
    );

ps.setInt(1, id);
ps.setString(2, n);
ps.setString(3, s);

ps.executeUpdate();

out.println("<h2>Attendance Marked Successfully </h2>");

con.close();
%>

</body>
</html>
