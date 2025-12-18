<html>
<body>
<h2>Thank you <%= request.getParameter("name") %> </h2>
<p>Your feedback:</p>
<p><%= request.getParameter("msg") %></p>
</body>
</html>
