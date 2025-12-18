<html>
<body>
<%
int a = Integer.parseInt(request.getParameter("n1"));
int b = Integer.parseInt(request.getParameter("n2"));
int sum = a + b;
%>

<h2>Sum = <%= sum %></h2>
</body>
</html>
