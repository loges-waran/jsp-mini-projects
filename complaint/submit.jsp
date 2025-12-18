<%@ page import="java.sql.*" %>
<html>
<body>

<%
String n = request.getParameter("name");
String c = request.getParameter("comp");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/testdb",
    "root",
    "root"
);

PreparedStatement ps =
    con.prepareStatement(
        "INSERT INTO complaints VALUES (?, ?)"
    );

ps.setString(1, n);
ps.setString(2, c);

ps.executeUpdate();

out.println("<h2>Complaint Submitted Successfully </h2>");

con.close();
%>

</body>
</html>
