<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,com.model.Restaurant" %>
<%
    List<Restaurant> list = (List<Restaurant>) request.getAttribute("restaurants");
%>
<%
    String userLocation = (String) session.getAttribute("userLocation");
    if (userLocation == null || userLocation.trim().isEmpty()) {
        userLocation = "Chennai, Tamil Nadu";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>FoodExpress - Online Food Ordering</title>
    <style>
        :root {
            --color-primary: #FF4B3A;      /* Tomato Red */
            --color-secondary: #32C36C;    /* Fresh Lime Green */
            --color-bg: #FFF7E6;           /* Warm Cream */
            --color-text: #222222;         /* Charcoal Black */
            --color-nav: #3E2A1E;          /* Dark Brown */
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--color-bg);
            color: var(--color-text);
            min-height: 100vh;
            padding: 16px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Header */
        header {
            background-color: #FFFFFF;
            border-radius: 16px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.08);
            padding: 12px 20px;
            margin-bottom: 20px;
        }

        .header-inner {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: auto 1fr auto; /* left: logo, center: search, right: location */
            align-items: center;
            column-gap: 16px;
        }

        /* logo LEFT */
        .logo-title {
            display: flex;
            align-items: center;
            gap: 8px;
            justify-content: flex-start;
        }

        .logo-title span {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--color-primary);
        }

        /* search CENTER */
        .search-bar {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .search-bar input[type="text"] {
            flex: 0 0 320px;      /* slightly extra width */
            padding: 8px 10px;
            border-radius: 8px;
            border: 1px solid #E5E7EB;
            background: #FFFFFF;
            font-size: 0.9rem;
            color: var(--color-text);
        }

        .search-bar input[type="text"]:focus {
            outline: none;
            border-color: var(--color-primary);
            box-shadow: 0 0 0 1px rgba(255,75,58,0.35);
        }

        .btn-primary {
            border: none;
            background-color: var(--color-primary);
            color: #FFFFFF;
            padding: 8px 16px;
            border-radius: 999px;
            font-size: 0.88rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s ease, transform 0.1s ease, box-shadow 0.1s ease;
            box-shadow: 0 4px 10px rgba(255,75,58,0.3);
        }

        .btn-primary:hover {
            background-color: #E53B2A;
            transform: translateY(-1px);
            box-shadow: 0 6px 14px rgba(255,75,58,0.4);
        }

        /* location RIGHT */
        .location-box {
            display: flex;
            align-items: center;
            gap: 6px;
            justify-content: flex-end;
        }

        .location-box .label {
            font-size: 0.9rem;
            color: #444444;
            padding: 7px 10px;
            border-radius: 8px;
            border: 1px solid #E5E7EB;
            background-color: #FFF7E6;
            min-width: 180px;
            text-align: center;
        }

        .location-box .change {
            font-size: 0.8rem;
            color: #888888;
        }

        /* Navigation */
        nav {
            background-color: var(--color-nav);
            padding: 12px 18px;
            border-radius: 12px;
            margin-bottom: 22px;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 18px;
            flex-wrap: wrap;
        }

        nav a {
            color: #FFFFFF;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 999px;
            font-weight: 600;
            font-size: 0.95rem;
            transition: background-color 0.2s ease, transform 0.1s ease;
        }

        nav a:hover {
            background-color: rgba(255,255,255,0.12);
            transform: translateY(-1px);
        }

        /* Section title */
        .section-title {
            background-color: #FFFFFF;
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 18px;
            text-align: center;
            box-shadow: 0 4px 16px rgba(0,0,0,0.05);
        }

        .section-title h2 {
            color: var(--color-text);
            font-size: 2rem;
        }

        /* Restaurant cards */
        .restaurant-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 22px;
            margin-bottom: 40px;
        }

        .restaurant-card {
            background-color: #FFFFFF;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.12);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            cursor: pointer;
        }

        .restaurant-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 16px 40px rgba(0,0,0,0.2);
        }

        .restaurant-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
            display: block;
        }

        .restaurant-content {
            padding: 16px 18px;
        }

        .restaurant-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 10px;
        }

        .restaurant-name {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--color-text);
            flex: 1;
        }

        .rating {
            background-color: var(--color-secondary);
            color: #FFFFFF;
            padding: 5px 12px;
            border-radius: 8px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 0.9rem;
        }

        .rating::before {
            content: "★";
            font-size: 1.1rem;
        }

        .restaurant-address {
            color: #555555;
            font-size: 0.95rem;
            margin-bottom: 10px;
            line-height: 1.4;
        }

        .restaurant-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 10px;
            border-top: 1px solid #F3E4D5;
        }

        .eta {
            color: var(--color-primary);
            font-weight: 600;
            font-size: 0.98rem;
        }

        .eta::before {
            content: "🕐 ";
        }

        .btn-link {
            display: inline-block;
            padding: 8px 18px;
            border-radius: 999px;
            border: none;
            background-color: var(--color-primary);
            color: #FFFFFF;
            font-size: 0.85rem;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(255,75,58,0.3);
            transition: background-color 0.2s ease, transform 0.1s ease, box-shadow 0.1s ease;
        }

        .btn-link:hover {
            background-color: #E53B2A;
            box-shadow: 0 6px 14px rgba(255,75,58,0.4);
            transform: translateY(-1px);
        }

        /* Responsive */
        @media (max-width: 900px) {
            .header-inner {
                grid-template-columns: 1fr;
                row-gap: 10px;
            }
            .logo-title {
                justify-content: center;
            }
            .search-bar {
                justify-content: center;
            }
            .location-box {
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }
            .restaurant-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<header>
    <div class="header-inner">
        <!-- logo LEFT -->
        <div class="logo-title">
            <span>&#x1F355; FoodExpress &#128642;</span>
        </div>

        <!-- search CENTER -->
        <form action="search" method="get" class="search-bar">
            <input type="text" name="q" maxlength="60"
                   placeholder="Search for restaurant, cuisine or a dish">
            <button type="submit" class="btn-primary">
                Search
            </button>
        </form>

       <!-- location RIGHT -->
<form action="setLocation" method="post" class="location-box">
    <span style="font-size:1.1rem;">📍</span>
    <input type="text" name="location"
           value="<%= userLocation %>"
           placeholder="Enter your city"
           style="
               padding:7px 10px;
               border-radius:8px;
               border:1px solid #E5E7EB;
               background:#FFFFFF;
               font-size:0.9rem;
               color:#444444;
               min-width:180px;
           ">
    <button type="submit"
            style="
                border:none;
                background-color:var(--color-primary);
                color:#fff;
                padding:7px 12px;
                border-radius:999px;
                font-size:0.8rem;
                font-weight:600;
                cursor:pointer;
            ">
        Change
    </button>
</form>
       
    </div>
</header>

<nav>
    <a href="restaurants">Home</a>
    <a href="restaurants">Restaurants</a>
    <a href="#">Menu</a>
    <a href="cart">Cart</a>
    <a href="orderHistory">Orders</a>
    <a href="profile">Profile</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">
    <div class="section-title">
        <h2>🍽 Popular Restaurants</h2>
    </div>

    <div class="restaurant-grid">
        <% if (list != null && !list.isEmpty()) {
               for (Restaurant r : list) { %>
        <div class="restaurant-card">
            <img class="restaurant-image"
                 src="images/<%= r.getImagePath() %>"
                 alt="<%= r.getName() %>">
            <div class="restaurant-content">
                <div class="restaurant-header">
                    <div class="restaurant-name"><%= r.getName() %></div>
                    <div class="rating"><%= r.getRating() %></div>
                </div>
                <div class="restaurant-address">
                    <%= r.getDescription() %><br>
                    <%= r.getAddress() %>
                </div>
                <div class="restaurant-footer">
                    <div class="eta"><%= r.getEtaMinutes() %> mins</div>
                    <form action="menu" method="get">
                        <input type="hidden" name="restaurantId" value="<%= r.getId() %>">
                        <button type="submit" class="btn-link">View Menu</button>
                    </form>
                </div>
            </div>
        </div>
        <% } } else { %>
        <p>No restaurants available.</p>
        <% } %>
    </div>
</div>
</body>
</html>
