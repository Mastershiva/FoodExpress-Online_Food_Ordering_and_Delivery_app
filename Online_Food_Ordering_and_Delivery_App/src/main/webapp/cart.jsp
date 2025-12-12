<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.model.Cart,com.model.CartItem,java.util.List" %>
<%
    Cart cart = (Cart) session.getAttribute("cart");
    List<CartItem> items = (cart != null) ? cart.getItems() : null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Cart | FoodExpress</title>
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
            max-width:1000px;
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
            margin-bottom:22px;
        }

        .brand{
            font-weight:700;
            font-size:1.3rem;
            color:var(--color-primary);
        }

        .nav ul{
            list-style:none;
            display:flex;
            gap:18px;
            font-size:.9rem;
        }

        .nav a{
            text-decoration:none;
            color:#f9fafb;
            padding:6px 12px;
            border-radius:999px;
            background-color:var(--color-nav);
            transition:background-color .2s ease,transform .1s ease;
        }

        .nav a:hover{
            background-color:#2a1c13;
            transform:translateY(-1px);
        }

        h2{
            color:var(--color-text);
            margin:10px 0 6px;
            font-size:1.4rem;
            font-weight:700;
        }

        .subtitle{
            color:#6b7280;
            font-size:.9rem;
            margin-bottom:18px;
        }

        table{
            width:100%;
            border-collapse:collapse;
            background:#ffffff;
            border-radius:12px;
            overflow:hidden;
            box-shadow:0 12px 30px rgba(0,0,0,.18);
        }

        th,td{
            padding:10px 12px;
            font-size:.9rem;
            text-align:left;
        }

        th{
            background:#FFE7D0; /* light tomato-cream mix */
            color:var(--color-text);
        }

        tr:nth-child(even){
            background:#FFF4E0;
        }

        .price{
            color:var(--color-secondary);
            font-weight:600;
        }

        .total-row td{
            border-top:1px solid #e5e7eb;
            font-weight:600;
        }

        .actions{
            margin-top:16px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            gap:10px;
            flex-wrap:wrap;
        }

        .btn-primary{
            padding:8px 18px;
            border-radius:999px;
            border:none;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:.9rem;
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

        .qty-wrapper{
            display:flex;
            align-items:center;
            gap:6px;
        }

        /* red minus, green plus */
        .qty-btn-minus{
            padding:2px 8px;
            border-radius:999px;
            border:none;
            background:#ef4444;
            color:#ffffff;
            font-size:.8rem;
            cursor:pointer;
        }

        .qty-btn-minus:hover{
            background:#dc2626;
        }

        .qty-btn-plus{
            padding:2px 8px;
            border-radius:999px;
            border:none;
            background:#22c55e;
            color:#ffffff;
            font-size:.8rem;
            cursor:pointer;
        }

        .qty-btn-plus:hover{
            background:#16a34a;
        }

        /* link styled as button */
        .link-btn{
            display:inline-block;
            padding:8px 16px;
            border-radius:999px;
            border:1px solid #e5e7eb;
            background:#ffffff;
            color:var(--color-text);
            font-size:.85rem;
            font-weight:600;
            text-decoration:none;
            cursor:pointer;
        }

        .link-btn:hover{
            background:#f3f4f6;
        }

        .btn-danger{
            padding:2px 10px;
            border-radius:999px;
            border:none;
            background:#ef4444;
            color:#ffffff;
            font-size:.8rem;
            cursor:pointer;
        }

        .btn-danger:hover{
            background:#dc2626;
        }
    </style>
</head>
<body>
<div class="shell">
    <div class="header">
        <div class="brand">FoodExpress</div>
        <nav class="nav">
            <ul>
                <li><a href="restaurants">Restaurants</a></li>
                <li><a href="cart">Cart</a></li>
                <li><a href="logout">Logout</a></li>
            </ul>
        </nav>
    </div>

    <h2>Your cart</h2>
    <p class="subtitle">Review your items before placing the order.</p>

    <%
        if (items == null || items.isEmpty()) {
    %>
        <p>No items in cart.</p>
        <a href="restaurants" class="link-btn">← Browse restaurants</a>
    <%
        } else {
    %>
    <table>
        <thead>
        <tr>
            <th>Item</th>
            <th>Qty</th>
            <th>Price</th>
            <th>Subtotal</th>
            <th></th>
        </tr>
        </thead>
        <tbody>
        <% for (CartItem c : items) { %>
            <tr>
                <td><%= c.getItemName() %></td>
                <td>
                    <form action="cart" method="post" style="display:flex;align-items:center;gap:6px;">
                        <input type="hidden" name="menuId" value="<%= c.getMenuId() %>">

                        <button type="submit" name="action" value="decrease"
                                class="qty-btn-minus">-</button>

                        <span><%= c.getQuantity() %></span>

                        <button type="submit" name="action" value="increase"
                                class="qty-btn-plus">+</button>
                    </form>
                </td>
                <td class="price">₹<%= c.getPrice() %></td>
                <td class="price">₹<%= c.getSubtotal() %></td>
                <td>
                    <form action="cart" method="post">
                        <input type="hidden" name="menuId" value="<%= c.getMenuId() %>">
                        <button type="submit" name="action" value="delete"
                                class="btn-danger">Delete</button>
                    </form>
                </td>
            </tr>
        <% } %>
        <tr class="total-row">
            <td colspan="4">Total</td>
            <td class="price">₹<%= cart.getTotal() %></td>
        </tr>
        </tbody>
    </table>

    <div class="actions">
        <a href="restaurants" class="link-btn">← Add more items</a>

        <form action="checkout" method="get">
            <button class="btn-primary" type="submit">Proceed to checkout</button>
        </form>
    </div>
    <%
        }
    %>
</div>
</body>
</html>
