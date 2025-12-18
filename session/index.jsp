<html>
<body>

<%
Integer count = (Integer)session.getAttribute("count");

if(count == null)
    count = 1;
else
    count = count + 1;

session.setAttribute("count", count);
%>

<h2>Your Visits: <%= count %></h2>

</body>
</html>
