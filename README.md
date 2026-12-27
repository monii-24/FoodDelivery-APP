# Food Delivery App

A food ordering web app built with Java (JSP), JDBC, MySQL, HTML, CSS and JavaScript.

## Features
- Browse restaurants and menus
- Add items to the cart and change quantity
- Confirm before removing an item
- Place orders, saved in MySQL

## How to run
1. In MySQL, run `CREATE DATABASE food_app;`
2. In Command Prompt, run `mysql -u root -p food_app < food_app.sql`
3. In Eclipse, create a Dynamic Web Project named `FoodDeliveryApp` and copy in the `src` folder
4. Add Apache Tomcat 10.1 and set `DB_PASSWORD` in its launch configuration
5. Start Tomcat and open `http://localhost:8080/FoodDeliveryApp/index.jsp`
