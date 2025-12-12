<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,com.model.Menu,com.model.Restaurant" %>
<%
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<Menu> menuItems  = (List<Menu>) request.getAttribute("menuItems");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Menu | FoodExpress</title>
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
            color:var(--color-text);
            padding:16px 0 40px;
        }

        .shell{
            width:90%;
            max-width:1200px;
            margin:0 auto;
        }

        .header{
            background:#ffffff;
            border-radius:16px;
            padding:10px 24px;
            display:flex;
            align-items:center;
            justify-content:space-between;
            box-shadow:0 8px 20px rgba(0,0,0,.12);
            margin-bottom:18px;
        }

        .brand{
            font-weight:700;
            font-size:1.3rem;
            color:var(--color-primary);
        }

        .back-btn {
            display:inline-flex;
            align-items:center;
            gap:6px;
            margin-top:16px;
            padding:7px 16px;
            border-radius:999px;
            border:none;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:0.85rem;
            font-weight:600;
            text-decoration:none;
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

        .nav{
            display:flex;
            align-items:center;
            gap:18px;
        }

        .nav a{
            text-decoration:none;
            color:#f9fafb;
            font-size:.9rem;
            padding:6px 12px;
            border-radius:999px;
            background-color:var(--color-nav);
            transition:background-color .2s ease,transform .1s ease;
        }

        .nav a:hover{
            background-color:#2a1c13;
            transform:translateY(-1px);
        }

        .title{
            margin:8px 0 4px;
            color:var(--color-text);
            font-size:1.4rem;
            font-weight:700;
        }

        .subtitle{
            color:#6b7280;
            font-size:.9rem;
            margin-bottom:14px;
        }

        /* cards grid */
        .grid{
            display:grid;
            grid-template-columns:repeat(auto-fill,minmax(260px,1fr));
            gap:18px;
        }

        .card{
            background:#ffffff;
            border-radius:14px;
            overflow:hidden;
            box-shadow:0 10px 28px rgba(0,0,0,.18);
            display:flex;
            flex-direction:column;
        }

        .card img{
            width:100%;
            height:160px;
            object-fit:cover;
        }

        .card-body{
            padding:12px 14px 14px;
        }

        .dish-name{
            font-size:1.05rem;
            font-weight:600;
            color:var(--color-text);
            margin-bottom:4px;
        }

        .cat{
            font-size:.8rem;
            color:#6b7280;
            margin-bottom:6px;
        }

        .price{
            color:var(--color-secondary);
            font-weight:600;
            font-size:.95rem;
            margin-bottom:8px;
        }

        .bottom-row{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-top:4px;
        }

        .qty-input{
            width:50px;
            padding:4px;
            border-radius:6px;
            border:1px solid #d1d5db;
            font-size:.85rem;
            text-align:center;
        }

        .btn-primary{
            padding:6px 12px;
            border-radius:999px;
            border:none;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:.8rem;
            cursor:pointer;
            font-weight:600;
            box-shadow:0 4px 10px rgba(255,75,58,0.3);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        .btn-primary:hover{
            background-color:#e53b2a;
            transform:translateY(-1px);
            box-shadow:0 6px 14px rgba(255,75,58,0.4);
        }

        /* new colored qty buttons */
        .qty-btn-minus{
            padding:4px 10px;
            border-radius:999px;
            border:none;
            background:#ef4444;       /* red */
            color:#ffffff;
            font-size:.85rem;
            cursor:pointer;
        }

        .qty-btn-minus:hover{
            background:#dc2626;
        }

        .qty-btn-plus{
            padding:4px 10px;
            border-radius:999px;
            border:none;
            background:#22c55e;       /* green */
            color:#ffffff;
            font-size:.85rem;
            cursor:pointer;
        }

        .qty-btn-plus:hover{
            background:#16a34a;
        }

        .back{
            margin-top:16px;
            font-size:.85rem;
        }

        .back a{
            color:var(--color-nav);
            text-decoration:none;
        }

        .back a:hover{
            text-decoration:underline;
        }

        @media(max-width:640px){
            .nav{
                gap:8px;
            }
            .nav a{
                padding:5px 10px;
                font-size:.8rem;
            }
        }
    </style>
</head>
<body>
<div class="shell">
    <div class="header">
        <div class="brand">FoodExpress</div>
        <div class="nav">
            <a href="restaurants">Home</a>
            <a href="restaurants">Restaurants</a>
            <a href="cart">Cart</a>
            <a href="profile">Profile</a>
            <a href="logout">Logout</a>
        </div>
    </div>

    <h2 class="title"><%= restaurant != null ? restaurant.getName() : "Menu" %></h2>
    <p class="subtitle">Pick your favourites and add them to the cart.</p>

    <div class="grid">
        <% if (menuItems != null && !menuItems.isEmpty()) {
               for (Menu m : menuItems) { %>
        <div class="card">
            <img src="images/<%= m.getImagePath() %>" alt="<%= m.getItemName() %>">

            <div class="card-body">
                <div class="dish-name"><%= m.getItemName() %></div>
                <div class="cat"><%= m.getCategory() %></div>
                <div class="price">₹<%= m.getPrice() %></div>

                <form action="cart" method="post">
                    <div class="bottom-row">
                        <input type="hidden" name="menuId" value="<%= m.getId() %>">

                        <div style="display:flex;align-items:center;gap:6px;">
                            <button type="button"
                                    class="qty-btn-minus"
                                    onclick="var q=this.nextElementSibling; if(parseInt(q.value)>1){q.value=parseInt(q.value)-1;}">-</button>

                            <input type="number" name="qty" value="1" min="1" class="qty-input">

                            <button type="button"
                                    class="qty-btn-plus"
                                    onclick="var q=this.previousElementSibling; q.value=parseInt(q.value)+1;">+</button>
                        </div>

                        <button type="submit" class="btn-primary">Add to cart</button>
                    </div>
                </form>
            </div>
        </div>
        <%   }
           } else { %>
        <p>No menu items available.</p>
        <% } %>
    </div>

    <p><a href="restaurants" class="back-btn"><span class="arrow">←</span> Back to restaurants</a></p>
</div>
</body>
</html>
