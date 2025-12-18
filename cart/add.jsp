<%@ page import="java.util.*" %>
<html>
<body>

<%
String[] items = request.getParameterValues("item");

ArrayList<String> cart =
    (ArrayList<String>) session.getAttribute("cart");

if (cart == null) {
    cart = new ArrayList<String>();
}

if (items != null) {
    for (String i : items) {
        cart.add(i);
    }
}

session.setAttribute("cart", cart);
%>

<h3>Items added to cart </h3>

<a href="index.jsp">Add More Items</a><br>
<a href="view.jsp">View Cart</a>

</body>
</html>
