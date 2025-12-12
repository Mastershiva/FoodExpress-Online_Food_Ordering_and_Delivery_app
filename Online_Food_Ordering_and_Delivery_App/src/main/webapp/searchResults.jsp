<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,com.model.Restaurant,com.model.Menu" %>
<%
    String keyword = (String) request.getAttribute("keyword");
    List<Restaurant> restaurantMatches = (List<Restaurant>) request.getAttribute("restaurantMatches");
    List<Menu> menuMatches = (List<Menu>) request.getAttribute("menuMatches");
    Restaurant searchRestaurant = (Restaurant) request.getAttribute("searchRestaurant");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results | FoodExpress</title>
    <style>
        :root {
            --color-primary: #FF4B3A;      /* Tomato Red */
            --color-secondary: #32C36C;    /* Fresh Lime Green */
            --color-bg: #FFF7E6;           /* Warm Cream */
            --color-text: #222222;         /* Charcoal Black */
            --color-nav: #3E2A1E;          /* Dark Brown */
        }

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:system-ui,"Segoe UI",Arial,sans-serif;
        }

        body{
            min-height:100vh;
            background-color:var(--color-bg);
            padding:20px;
        }
   .back-btn {
    display:inline-flex;
    align-items:center;
    gap:6px;
    margin-top:16px;                 /* gap from top */
    padding:7px 16px;
    border-radius:999px;
    border:none;
    background-color:var(--color-primary);  /* same orange */
    color:#ffffff;
    font-size:0.85rem;
    font-weight:600;
    text-decoration:none;        /* underline text */
    cursor:pointer;
    box-shadow:0 4px 10px rgba(255,75,58,0.3);
    transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
}

.back-btn:hover {
    background-color:#E53B2A;
    transform:translateY(-1px);
    box-shadow:0 6px 14px rgba(255,75,58,0.4);
}

.back-btn span.arrow {
    font-size:0.9rem;
}
   

        .shell{
            max-width:1100px;
            margin:0 auto;
        }

        h1{
            color:var(--color-text);
            margin-bottom:8px;
            font-size:1.5rem;
        }

        .sub{
            color:#6b7280;
            font-size:.9rem;
            margin-bottom:18px;
        }

        section{
            background:#ffffff;
            border-radius:12px;
            padding:16px 18px;
            margin-bottom:18px;
            box-shadow:0 10px 30px rgba(0,0,0,.12);
            border:1px solid #f3e4d5;
        }

        h2{
            font-size:1.1rem;
            margin-bottom:8px;
            color:var(--color-text);
        }

        ul{
            list-style:none;
        }

        li{
            margin-bottom:8px;
            font-size:.9rem;
        }

        .link-btn{
            display:inline-block;
            padding:6px 14px;
            border-radius:999px;
            border:1px solid #e5e7eb;
            background:#ffffff;
            color:var(--color-text);
            font-size:.8rem;
            font-weight:600;
            text-decoration:none;
            cursor:pointer;
        }

        .link-btn:hover{
            background:#f3f4f6;
        }

        .btn-link{
            display:inline-block;
            padding:8px 18px;
            border-radius:999px;
            border:none;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:.85rem;
            font-weight:600;
            text-decoration:none;
            cursor:pointer;
            box-shadow:0 4px 10px rgba(255,75,58,0.3);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        .btn-link:hover{
            background-color:#e53b2a;
            box-shadow:0 6px 14px rgba(255,75,58,0.4);
            transform:translateY(-1px);
        }

        a{
            color:var(--color-nav);
            text-decoration:none;
        }

        a:hover{
            text-decoration:underline;
        }

        .pill{
            display:inline-block;
            padding:2px 8px;
            border-radius:999px;
            background:#f3f4f6;
            font-size:.75rem;
            margin-left:6px;
            color:#374151;
        }
    </style>
</head>
<body>
<div class="shell">
    <h1>Search results for "<%= keyword %>"</h1>
    <p class="sub">
        <% if (searchRestaurant != null) { %>
            within restaurant <strong><%= searchRestaurant.getName() %></strong>
        <% } else { %>
            across restaurants and menu items
        <% } %>
    </p>

    <% if (restaurantMatches != null) { %>
    <section>
        <h2>Matching restaurants</h2>
        <ul>
        <% boolean anyRest = false;
           for (Restaurant r : restaurantMatches) {
               if (r.getName().toLowerCase().contains(keyword.toLowerCase())) {
                   anyRest = true;
        %>
           <li>
               <a href="menu?restaurantId=<%= r.getId() %>" class="btn-link">
                   <%= r.getName() %>
               </a>
               <span class="pill"><%= r.getAddress() %></span>
           </li>
        <%   }
           }
           if (!anyRest) { %>
            <li>No restaurants found.</li>
        <% } %>
        </ul>
    </section>
    <% } %>

    <section>
        <h2>Matching dishes</h2>
        <ul>
        <% if (menuMatches != null && !menuMatches.isEmpty()) {
               for (Menu m : menuMatches) { %>
            <li>
                <strong><%= m.getItemName() %></strong>
                <span class="pill"><%= m.getCategory() %></span>
                <span class="pill">₹<%= m.getPrice() %></span>
                <a href="menu?restaurantId=<%= m.getRestaurantId() %>" class="btn-link">View restaurant</a>
            </li>
        <%     }
           } else { %>
            <li>No dishes found.</li>
        <% } %>
        </ul>
    </section>

    <p style="margin-top:10px;"><a href="restaurants" class="back-btn">← Back to restaurants</a></p>
</div>
</body>
</html>
