<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.model.Cart,com.model.CartItem,java.util.List,com.model.Address" %>
<%
    Cart cart = (Cart) session.getAttribute("cart");
    List<CartItem> items = (cart != null) ? cart.getItems() : null;
    List<Address> addresses = (List<Address>) request.getAttribute("addresses");
    String error = (String) request.getAttribute("error");

    double subtotal = (cart != null) ? cart.getTotal() : 0.0;
    double delivery = (subtotal > 0) ? 20.0 : 0.0;

    double gstRate = 5.0;                         // 5% GST on items
    double gstAmount = (subtotal * gstRate) / 100.0; // GST amount [web:257][web:258]

    double totalPayable = subtotal + gstAmount + delivery;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout | FoodExpress</title>
    <style>
        :root {
            --color-primary: #FF4B3A;
            --color-secondary: #32C36C;
            --color-bg: #FFF7E6;
            --color-text: #222222;
            --color-nav: #3E2A1E;
        }

        *{margin:0;padding:0;box-sizing:border-box;font-family:system-ui,"Segoe UI",Arial,sans-serif;}

        body{
            min-height:100vh;
            background-color:var(--color-bg);
            color:var(--color-text);
            padding:28px 40px;
        }

        .shell{
            max-width:1200px;
            margin:0 auto;
            min-height:80vh;
            display:flex;
            flex-direction:column;
        }

        .page-title{
            font-size:1.8rem;
            font-weight:700;
            margin-bottom:20px;
        }

        .grid{
            flex:1;
            display:grid;
            grid-template-columns:1.5fr 1fr;
            gap:26px;
            align-items:stretch;
        }

        .card{
            background:#ffffff;
            border-radius:20px;
            padding:22px 24px 20px;
            box-shadow:0 22px 55px rgba(0,0,0,.16);
            display:flex;
            flex-direction:column;
        }

        h2{
            font-size:1.4rem;
            margin-bottom:8px;
            color:var(--color-text);
        }

        .sub{
            font-size:0.95rem;
            color:#6b7280;
            margin-bottom:16px;
        }

        .error{
            color:#b91c1c;
            font-size:.9rem;
            margin-bottom:10px;
        }

        /* left: order items */
        .item-row{
            display:flex;
            justify-content:space-between;
            align-items:flex-start;
            margin-bottom:10px;
            font-size:0.98rem;
        }

        .item-name{
            font-weight:600;
        }

        .muted{
            color:#6b7280;
            font-size:.9rem;
            margin-top:2px;
        }

        .eta-box{
            margin-top:14px;
            padding:10px 12px;
            border-radius:12px;
            background:#FFF1D6;
            font-size:.95rem;
        }

        .summary-box{
            margin-top:16px;
            padding:12px 14px;
            border-radius:12px;
            background:#FFF4E0;
            font-size:.95rem;
        }

        .summary-row{
            display:flex;
            justify-content:space-between;
            margin-top:6px;
        }

        .summary-row.total{
            font-weight:700;
            font-size:1rem;
        }

        /* right: address + continue */
        ul{list-style:none;margin:0 0 14px 0;padding:0;}
        li{margin-bottom:8px;font-size:.98rem;color:#374151;line-height:1.4;}

        label{cursor:pointer;}

        input[type="radio"]{margin-right:6px;}

        .btn-primary{
            width:100%;
            padding:11px 0;
            border:none;
            border-radius:999px;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:1rem;
            cursor:pointer;
            font-weight:600;
            box-shadow:0 4px 12px rgba(255,75,58,0.35);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
            margin-top:4px;
        }

        .btn-primary:hover{
            background-color:#e53b2a;
            transform:translateY(-1px);
            box-shadow:0 6px 18px rgba(255,75,58,0.45);
        }

        .links-row{
            margin-top:14px;
            display:flex;
            justify-content:space-between;
            gap:10px;
            align-items:center;
        }

        a.back-btn{
            display:inline-flex;
            align-items:center;
            gap:6px;
            padding:8px 18px;
            border-radius:999px;
            border:none;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:0.9rem;
            font-weight:600;
            text-decoration:none;
            cursor:pointer;
            box-shadow:0 4px 12px rgba(255,75,58,0.35);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        a.back-btn:hover{
            background-color:#E53B2A;
            transform:translateY(-1px);
            box-shadow:0 6px 18px rgba(255,75,58,0.45);
        }

        a.back-btn .arrow{font-size:0.95rem;}

        a.link-plain{
            font-size:.9rem;
            color:#6b7280;
            text-decoration:none;
        }

        a.link-plain:hover{text-decoration:underline;}

        @media(max-width:900px){
            body{padding:18px 14px;}
            .shell{min-height:auto;}
            .grid{grid-template-columns:1fr;gap:18px;}
            .card{border-radius:16px;}
        }
    </style>
</head>
<body>
<div class="shell">
    <h1 class="page-title">Checkout</h1>

    <div class="grid">
        <!-- LEFT: Order items -->
        <div class="card">
            <h2>Order items</h2>
            <p class="sub">Review your items before placing the order.</p>

            <% if (items == null || items.isEmpty()) { %>
                <p>No items in cart.</p>
                <a href="cart" class="back-btn"><span class="arrow">←</span> Back to cart</a>
            <% } else { %>

                <% for (CartItem c : items) { %>
                    <div class="item-row">
                        <div>
                            <div class="item-name"><%= c.getItemName() %></div>
                            <div class="muted">Qty: <%= c.getQuantity() %> × ₹<%= c.getPrice() %></div>
                        </div>
                        <div class="item-name">₹<%= c.getSubtotal() %></div>
                    </div>
                <% } %>

                <div class="eta-box">
                    <strong>Estimated delivery time:</strong>
                    <div>30–45 mins (based on your location and restaurant load).</div>
                </div>

                <div class="summary-box">
                    <div class="summary-row">
                        <span>Subtotal</span>
                        <span>₹<%= String.format("%.2f", subtotal) %></span>
                    </div>
                    <div class="summary-row">
                        <span>GST (<%= gstRate %>%)</span>
                        <span>₹<%= String.format("%.2f", gstAmount) %></span>
                    </div>
                    <div class="summary-row">
                        <span>Delivery</span>
                        <span>₹<%= String.format("%.2f", delivery) %></span>
                    </div>
                    <div class="summary-row total">
                        <span>Total Payable</span>
                        <span>₹<%= String.format("%.2f", totalPayable) %></span>
                    </div>
                </div>
            <% } %>
        </div>

        <!-- RIGHT: Address selection -->
        <div class="card">
            <h2>Delivery address</h2>
            <p class="sub">Choose where your order should be delivered.</p>

            <% if (error != null) { %>
                <p class="error"><%= error %></p>
            <% } %>

            <form action="checkout" method="post" style="flex:1;display:flex;flex-direction:column;">
                <ul style="flex:1;">
                <% if (addresses != null && !addresses.isEmpty()) {
                       for (Address a : addresses) { %>
                    <li>
                        <label>
                            <input type="radio" name="addressId" value="<%= a.getId() %>"
                                   <%= a.isDefaultAddress() ? "checked" : "" %> >
                            <strong><%= a.getLabel() %></strong> -
                            <%= a.getLine1() %>
                            <% if (a.getLine2() != null && !a.getLine2().isEmpty()) { %>,
                                <%= a.getLine2() %>
                            <% } %>,
                            <%= a.getCity() %>, <%= a.getState() %> - <%= a.getPincode() %>
                        </label>
                    </li>
                <%   }
                   } else { %>
                    <li>No saved addresses found. Please add one in your profile page first.</li>
                <% } %>
                </ul>

                <% if (addresses != null && !addresses.isEmpty() && items != null && !items.isEmpty()) { %>
                    <button type="submit" class="btn-primary">Continue to payment</button>
                <% } %>
            </form>

            <div class="links-row">
                <a href="profile" class="link-plain">Manage addresses</a>
                <a href="cart" class="back-btn"><span class="arrow">←</span> Back to cart</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
