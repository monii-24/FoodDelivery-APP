var direct = {
  "Rava Dosa":"Rava dosa.JPG", "Manchow Soup":"Veg Manchow Soup.jpg",
  "Veg Biryani":"Vegetable Biryani.JPG", "Mutton Biryani":"Mutton Biryani.jpg",
  "Paneer Biryani":"Paneer Biriyani 02.jpg", "Egg Biryani":"Hyderabadi egg biryani.jpg",
  "Chole Bhature":"A Plate of Chole Bhature.JPG",
  "Veg Sushi":"Fujiyama, Brixton, London (3567129039).jpg", "Salmon Sushi":"Salmon nigiri sushi.jpg",
  "Mango Shake":"Mango shake.jpg", "Orange Juice":"Freshly Squeezed Orange Juice.jpg",
  "Watermelon Juice":"Watermelon Juice.jpg", "Strawberry Smoothie":"Glass of strawberry smoothie (6828826294).jpg",
  "Chocolate Brownie":"Chocolatebrownie.JPG", "Fish Burger":"Fish burger.jpg","Double Cheese Burger":"Burger King double cheeseburger.jpg",
  "Juice Junction":"Glass of Mango Juice.jpg"
};

var wiki = {
  "Spice Hub":"Masala_dosa", "Pizza Point":"Pizza", "Biryani House":"Hyderabadi_biryani", "Dragon Wok":"Chow_mein", "Sweet Tooth":"Dessert",
  "Burger Barn":"Hamburger", "Taco Town":"Taco", "Punjabi Dhaba":"Butter_chicken", "Sushi Story":"Sushi",
  "Idli Vada":"Idli", "Pongal":"Pongal_(dish)", "Filter Coffee":"Indian_filter_coffee",
  "Margherita Pizza":"Pizza_Margherita", "Pasta Alfredo":"Fettuccine_Alfredo", "Farmhouse Pizza":"Pizza",
  "Chicken Biryani":"Hyderabadi_biryani", "Hakka Noodles":"Chow_mein", "Veg Manchurian":"Gobi_manchurian",
  "Veg Fried Rice":"Fried_rice", "Spring Rolls":"Spring_roll", "Rasmalai":"Ras_malai", "Ice Cream Sundae":"Sundae",
  "Veg Burger":"Veggie_burger", "Chicken Burger":"Chicken_sandwich", "Cheese Burger":"Cheeseburger",
  "Fish Burger":"Filet-o-Fish", "Slider Burger":"Slider_(sandwich)",
  "Veg Tacos":"Taco", "Chicken Tacos":"Taco", "Paneer Butter Masala":"Shahi_paneer", "Butter Naan":"Naan",
  "Sweet Lassi":"Lassi", "Tempura Roll":"Tempura", "Fresh Lime Soda":"Limeade",
  "Dumplings":"Dumpling", "Onion Rings":"Onion_ring", "Churros":"Churro"
};

var backup = { "Veg Manchurian": ["Manchurian_(dish)", "Indian_Chinese_cuisine"] };

document.querySelectorAll(".pic").forEach(function (box) {
  var name = box.getAttribute("data-name");
  function show(src) {
    var img = document.createElement("img");
    img.alt = name;
    img.onerror = function () { img.remove(); };
    img.src = src;
    box.appendChild(img);
  }
  if (direct[name]) {
    show("https://commons.wikimedia.org/wiki/Special:FilePath/" + encodeURIComponent(direct[name]) + "?width=500");
    return;
  }
  var titles = [wiki[name] || name.replace(/ /g, "_")].concat(backup[name] || []);
  function load(i) {
    if (i >= titles.length) return;
    fetch("https://en.wikipedia.org/api/rest_v1/page/summary/" + encodeURIComponent(titles[i]))
      .then(function (res) { return res.json(); })
      .then(function (data) {
        if (data.thumbnail) show(data.thumbnail.source);
        else load(i + 1);
      })
      .catch(function () { load(i + 1); });
  }
  load(0);
});