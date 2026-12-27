<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu</title>
<style>
  body { margin: 0; min-height: 100vh; font-family: Arial, sans-serif; text-align: center; background: linear-gradient(160deg, #240b36, #5c1a4a, #240b36) fixed; }
  h1 { color: #ffd166; font-size: 42px; margin: 0; padding: 35px; }
  .grid { display: flex; flex-wrap: wrap; justify-content: center; gap: 30px; padding: 20px 70px; }
  .card { width: 220px; background: #fffaf0; border: 2px solid #ffd166; border-radius: 18px; overflow: hidden; box-shadow: 0 10px 26px rgba(0,0,0,0.45); animation: pop 0.6s ease both; }
  @keyframes pop { from { opacity: 0; transform: translateY(40px) scale(0.8); } }
  .card:hover { box-shadow: 0 0 28px #ffd166; }
  .pic { position: relative; height: 160px; line-height: 160px; font-size: 60px; background: #ffe8cc; }
  .pic img { position: absolute; left: 0; top: 0; width: 100%; height: 100%; object-fit: cover; }
  .card h3 { color: #3d0c11; margin: 14px 8px 8px; }
  .price { display: inline-block; margin-bottom: 16px; padding: 6px 18px; border-radius: 20px; background: #b5122b; color: white; font-weight: bold; }
  .back { display: inline-block; margin: 20px 0 30px; padding: 12px 24px; border-radius: 25px; background: #ffd166; color: #240b36; text-decoration: none; font-weight: bold; }
  .side { position: fixed; font-size: 44px; animation: float 3s ease-in-out infinite; pointer-events: none; z-index: 5; }
  @keyframes float { 50% { transform: translateY(-30px) rotate(15deg); } }
</style>
<style>
  :has(> .card) {
    display: grid !important;
    grid-template-columns: repeat(3, 280px) !important;
    justify-content: center !important;
    gap: 34px !important;
    padding: 30px 0 !important;
  }
  .card {
    width: 100% !important;
    margin: 0 !important;
  }
</style>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Poppins:wght@500;600&display=swap" rel="stylesheet">
<%
  String[] colors = {
    "#9a5b34",  // terracotta
    "#2f6f6a",  // teal
    "#96485a",  // rose
    "#66703a",  // olive
    "#8c4a3f",  // brick
    "#46688a",  // steel blue
    "#75604d",  // mocha
    "#806526"   // mustard
  };
  String pageId = request.getParameter("id");
  int colorNo = 0;
  if (pageId != null && pageId.matches("\\d{1,6}")) {
    colorNo = Integer.parseInt(pageId) % colors.length;
  }
  String bg = colors[colorNo];
%>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@1,600;1,700&display=swap" rel="stylesheet">
<style>
  body {
    background: <%= bg %> !important;
  }
  h1, .card h3, .back {
    font-family: 'Playfair Display', serif !important;
    font-style: italic !important;
  }
</style>
<% if ("10".equals(request.getParameter("id"))) { %>
<style>
  :has(> .card) {
    grid-template-columns: repeat(3, 230px) !important;
  }
  .pic {
    height: 150px !important;
    line-height: 150px !important;
  }
  .pic img {
    object-fit: contain !important;
  }
</style>
<% } %>
</head>
<script>
document.addEventListener('submit', function (e) {
  var card = e.target.closest('.card');
  var img = card && card.querySelector('.pic img');
  if (!img) return;
  var input = document.createElement('input');
  input.type = 'hidden';
  input.name = 'img';
  input.value = img.src;
  e.target.appendChild(input);
});
</script>
<body>
<span class="side" style="left:10px; top:30%">&#127839;</span>
<span class="side" style="left:10px; top:70%; animation-delay:1s">&#127846;</span>
<span class="side" style="right:10px; top:35%; animation-delay:0.5s">&#127790;</span>
<span class="side" style="right:10px; top:75%; animation-delay:1.5s">&#129380;</span>
<%
  Class.forName("com.mysql.cj.jdbc.Driver");
  try (java.sql.Connection con = java.sql.DriverManager.getConnection(
          "jdbc:mysql://localhost:3306/food_app", "root", System.getenv("DB_PASSWORD"));
       java.sql.PreparedStatement ps = con.prepareStatement(
          "SELECT m.item_name, m.price, r.name FROM menu_item m JOIN restaurant r ON m.restaurant_id = r.restaurant_id WHERE m.restaurant_id = ?")) {
    ps.setString(1, request.getParameter("id"));
    try (java.sql.ResultSet rs = ps.executeQuery()) {
      if (rs.next()) {
%>
<h1>&#127869; <%= rs.getString("name") %> Menu</h1>
<div class="grid">
<%
        do {
%>
  <div class="card">
    <div class="pic" data-name="<%= rs.getString("item_name") %>">&#127869;</div>
    <h3><%= rs.getString("item_name") %></h3>
    <span class="price">&#8377; <%= rs.getString("price") %></span>
    <form action="cart.jsp" method="post">
  <input type="hidden" name="name" value="<%= rs.getString("item_name") %>">
  <input type="hidden" name="price" value="<%= rs.getString("price") %>">
  <button type="submit">Add to Cart</button>
</form>
  </div>
<%
        } while (rs.next());
%>
</div>
<%
      }
    }
  }
%>
<a class="back" href="index.jsp">&#8592; Back to restaurants</a>
<script src="photos.js"></script>
</body>
</html>