<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.util.*,java.sql.*,java.math.BigDecimal" %>
<%
  request.setCharacterEncoding("UTF-8");
  Map<String,Integer> qty = (Map<String,Integer>) session.getAttribute("qty");
  Map<String,BigDecimal> price = (Map<String,BigDecimal>) session.getAttribute("price");
  if (qty == null) {
    qty = new LinkedHashMap<>();
    price = new HashMap<>();
    session.setAttribute("qty", qty);
    session.setAttribute("price", price);
  }

  boolean post = "POST".equals(request.getMethod());
  String name = request.getParameter("name");
  if (post && name != null) {
    price.put(name, new BigDecimal(request.getParameter("price")));
    session.setAttribute("img:" + name, request.getParameter("img"));
    qty.merge(name, 1, Integer::sum);
    response.sendRedirect("cart.jsp");
    return;
  }

  String changed = request.getParameter("item");
  if (post && changed != null) {
    String op = request.getParameter("op");
    if ("plus".equals(op)) qty.computeIfPresent(changed, (k, v) -> v + 1);
    else if ("minus".equals(op)) qty.computeIfPresent(changed, (k, v) -> v > 1 ? v - 1 : null);
    else if ("remove".equals(op)) qty.remove(changed);
    response.sendRedirect("cart.jsp");
    return;
  }

  BigDecimal total = BigDecimal.ZERO;
  for (String item : qty.keySet())
    total = total.add(price.get(item).multiply(BigDecimal.valueOf(qty.get(item))));

  if (post && !qty.isEmpty()) {
    Class.forName("com.mysql.cj.jdbc.Driver");
    try (Connection con = DriverManager.getConnection(
           "jdbc:mysql://localhost:3306/food_app", "root", System.getenv("DB_PASSWORD"))) {
      con.setAutoCommit(false);
      PreparedStatement order = con.prepareStatement(
          "INSERT INTO cart_orders(total,customer,phone,address) VALUES(?,?,?,?)",
          Statement.RETURN_GENERATED_KEYS);
      order.setBigDecimal(1, total);
      order.setString(2, request.getParameter("customer"));
      order.setString(3, request.getParameter("phone"));
      order.setString(4, request.getParameter("address"));
      order.executeUpdate();
      ResultSet key = order.getGeneratedKeys();
      key.next();
      int orderId = key.getInt(1);
      PreparedStatement line = con.prepareStatement(
          "INSERT INTO cart_order_items(order_id,item_name,price,quantity) VALUES(?,?,?,?)");
      for (String item : qty.keySet()) {
        line.setInt(1, orderId);
        line.setString(2, item);
        line.setBigDecimal(3, price.get(item));
        line.setInt(4, qty.get(item));
        line.executeUpdate();
      }
      con.commit();
    }
    qty.clear();
    price.clear();
    response.sendRedirect("cart.jsp?done=1");
    return;
  }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style>
  body { margin:0; min-height:100vh; padding:30px; font-family:Arial; color:#fff;
    background:linear-gradient(-45deg,#8c4a3f,#96485a,#46688a,#2f6f6a);
    background-size:400% 400%; animation:move 12s ease infinite; }
  @keyframes move { 0%,100% {background-position:0% 50%} 50% {background-position:100% 50%} }
  .panel { max-width:620px; margin:0 auto; }
  h1 { font-style:italic; color:#ffd166; }
  .item { display:flex; gap:18px; align-items:center; background:#fffaf0; color:#3d0c11;
    padding:12px; margin-bottom:14px; border-radius:16px; }
  .item img { width:120px; height:95px; object-fit:cover; border-radius:12px; }
  input:not([type=hidden]), textarea { width:100%; max-width:360px; padding:10px;
    margin-bottom:8px; border:0; border-radius:10px; font-family:Arial; }
  button { padding:8px 16px; margin:6px 4px 0 0; border:0; border-radius:20px;
    background:#c62828; color:#fff; font-weight:bold; cursor:pointer; }
  a { color:#ffd166; display:inline-block; margin-top:16px; }
</style>
</head>
<body>
<div class="panel">
  <h1>Your Cart</h1>
  <% if (request.getParameter("done") != null) { %><h2>Order placed!</h2><% } %>
  <% for (String item : qty.keySet()) {
       String safe = item.replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;");
       String src = (String) session.getAttribute("img:" + item); %>
    <div class="item">
      <% if (src != null && src.startsWith("http")) { %>
        <img src="<%= src.replace("&","&amp;").replace("\"","&quot;") %>" alt="">
      <% } %>
      <div>
        <b><%= safe %></b><br><%= qty.get(item) %> × ₹<%= price.get(item) %>
        <form method="post">
          <input type="hidden" name="item" value="<%= safe %>">
          <button name="op" value="minus">−</button>
          <button name="op" value="plus">+</button>
          <button name="op" value="remove" onclick="return confirm('Remove this item?')">Remove</button>
        </form>
      </div>
    </div>
  <% } %>
  <% if (!qty.isEmpty()) { %>
    <h2>Total: ₹<%= total %></h2>
    <form method="post">
      <input name="customer" placeholder="Your name" maxlength="100" required><br>
      <input name="phone" placeholder="10-digit phone" pattern="[0-9]{10}" required><br>
      <textarea name="address" placeholder="Delivery address" maxlength="255" required></textarea><br>
      <button type="submit">Place Order</button>
    </form>
  <% } %>
  <a href="index.jsp">Back to restaurants</a>
</div>
</body>
</html>