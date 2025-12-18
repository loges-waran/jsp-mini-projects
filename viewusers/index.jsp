<%@ page import="java.sql.*" %>
<html>
<body>

<h2>Users List</h2>

<table border="1" cellpadding="10">
<tr>
    <th>Username</th>
    <th>Password</th>
</tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/testdb",
    "root",
    "root"
);

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM users");

while(rs.next()) {
%>
<tr>
    <td><%= rs.getString(1) %></td>
    <td><%= rs.getString(2) %></td>
</tr>
<%
}

con.close();
%>

</table>

</body>
</html>
