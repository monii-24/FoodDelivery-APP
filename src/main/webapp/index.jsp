<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Delivery App</title>
<style>
  body { margin: 0; font-family: Arial, sans-serif; background: #fff6e9; }
  header { text-align: center; color: white; padding: 65px 20px; border-radius: 0 0 50px 50px; box-shadow: 0 8px 24px rgba(0,0,0,0.3);
    background: url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='240' height='160' font-size='30' opacity='0.3'><text x='10' y='40'>🍕</text><text x='90' y='60'>🍔</text><text x='170' y='35'>🍜</text><text x='40' y='115'>🍩</text><text x='130' y='130'>🌮</text><text x='195' y='105'>🍣</text></svg>"), linear-gradient(120deg, #6a040f, #b5122b, #6a040f); }
  header h1 { font-size: 54px; margin: 0; text-shadow: 3px 3px 8px rgba(0,0,0,0.6); }
  header p { font-size: 22px; color: #ffd166; font-weight: bold; }
  .side { position: fixed; font-size: 44px; animation: float 3s ease-in-out infinite; pointer-events: none; z-index: 5; }
  @keyframes float { 50% { transform: translateY(-30px) rotate(15deg); } }
  h2 { text-align: center; color: #6a040f; font-size: 32px; }
  .grid { display: grid; grid-template-columns: repeat(5, 1fr); gap: 36px 20px; max-width: 1150px; margin: 0 auto; padding: 10px 20px 40px; }
  .card { background: white; border-radius: 18px; overflow: hidden; text-align: center; text-decoration: none; color: #3d0c11; box-shadow: 0 8px 22px rgba(106,4,15,0.18); transition: 0.25s; }
  .card:hover { transform: translateY(-8px); box-shadow: 0 16px 30px rgba(106,4,15,0.35); }
  .pic { position: relative; height: 150px; line-height: 150px; font-size: 60px; background: #ffe8cc; }
  .pic img { position: absolute; left: 0; top: 0; width: 100%; height: 100%; object-fit: cover; }
  .info { padding: 14px; }
  .info h3 { margin: 0 0 6px; }
  .rating { display: inline-block; margin-top: 8px; background: #2b9348; color: white; padding: 5px 12px; border-radius: 20px; }
</style>
<link href="https://fonts.googleapis.com/css2?family=Lobster&family=Dancing+Script:wght@700&display=swap" rel="stylesheet">
<style>
  header h1 { font-family: 'Lobster', cursive; font-size: 72px; letter-spacing: 2px; text-shadow: none;
    background: linear-gradient(180deg, #fff6d5, #ffd166, #ffb703); -webkit-background-clip: text; background-clip: text;
    color: transparent; filter: drop-shadow(3px 4px 3px rgba(0,0,0,0.6)); }
  header p { display: inline-block; font-family: 'Dancing Script', cursive; font-size: 32px; color: white; margin-top: 14px;
    padding: 6px 30px; border: 2px solid #ffd166; border-radius: 40px; background: rgba(0,0,0,0.25); }
</style>
</head>
<body>
<span class="side" style="left:8px; top:30%">&#127829;</span>
<span class="side" style="left:8px; top:65%; animation-delay:1s">&#127849;</span>
<span class="side" style="right:8px; top:40%; animation-delay:0.5s">&#127828;</span>
<span class="side" style="right:8px; top:75%; animation-delay:1.5s">&#128757;</span>
<header>
  <h1>Food Delivery App</h1>
  <p>Hot and fresh food at your door</p>
</header>
<h2>&#11088; Popular Restaurants &#11088;</h2>
<div class="grid">
<%
  Class.forName("com.mysql.cj.jdbc.Driver");
  try (java.sql.Connection con = java.sql.DriverManager.getConnection(
          "jdbc:mysql://localhost:3306/food_app", "root", System.getenv("DB_PASSWORD"));
       java.sql.Statement st = con.createStatement();
       java.sql.ResultSet rs = st.executeQuery("SELECT * FROM restaurant ORDER BY restaurant_id LIMIT 10")) {
    while (rs.next()) {
%>
  <a class="card" href="menu.jsp?id=<%= rs.getString("restaurant_id") %>">
    <div class="pic" data-name="<%= rs.getString("name") %>">&#127869;</div>
    <div class="info">
      <h3><%= rs.getString("name") %></h3>
      <div><%= rs.getString("cuisine") %></div>
      <span class="rating">&#9733; <%= rs.getString("rating") %></span>
    </div>
  </a>
<%
    }
  }
%>
</div>
<script src="photos.js"></script>
</body>
</html>