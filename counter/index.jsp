<html>
<body>

<%
Integer count = (Integer)application.getAttribute("count");

if(count == null)
    count = 1;
else
    count = count + 1;

application.setAttribute("count", count);
%>

<h2>Page Visits: <%= count %></h2>

</body>
</html>
