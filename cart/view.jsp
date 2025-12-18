<%@ page import="java.util.*" %>
<html>
<body>

<h2>Your Cart</h2>

<%
ArrayList<String> cart =
    (ArrayList<String>) session.getAttribute("cart");

if (cart == null || cart.size() == 0) {
%>
    <p>Cart is empty </p>
<%
} else {
%>
    <ul>
    <% for(String i : cart) { %>
        <li><%= i %></li>
    <% } %>
    </ul>
<%
}
%>

<a href="index.jsp">Back to Shop</a>

</body>
</html>
