<html>
<body>

<%
String p = request.getParameter("pass");

if(p.length() >= 6) {
%>
<h2>Password is VALID </h2>
<%
} else {
%>
<h2>Password is INVALID  (min 6 chars)</h2>
<%
}
%>

</body>
</html>
