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
    con.prepareStatement(
        "SELECT * FROM users WHERE username=? AND password=?"
    );

ps.setString(1, u);
ps.setString(2, p);

ResultSet rs = ps.executeQuery();

if(rs.next()) {
    out.println("<h2>Login Successful 😊</h2>");
} else {
    out.println("<h2>Invalid Login ❌</h2>");
}

con.close();
%>

</body>
</html>
