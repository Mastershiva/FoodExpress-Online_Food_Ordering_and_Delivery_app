<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.model.Cart,com.model.CartItem,java.util.List" %>
<%
    Cart cart = (Cart) session.getAttribute("cart");
    double subtotal = (cart != null) ? cart.getTotal() : 0.0;

    double gstRate = 5.0;                          // 5% GST
    double gstAmount = (subtotal * gstRate) / 100.0;
    double delivery = (subtotal > 0) ? 20.0 : 0.0; // same delivery as checkout
    double grandTotal = subtotal + gstAmount + delivery;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Payment | FoodExpress</title>
    <style>
        :root {
            --color-primary: #FF4B3A;
            --color-secondary: #32C36C;
            --color-bg: #FFF7E6;
            --color-text: #222222;
            --color-nav: #3E2A1E;
            --color-success: #22C55E;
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
            display:flex;
            align-items:center;
            justify-content:center;
            padding:20px;
            color:var(--color-text);
        }

        .card{
            width:520px;
            max-width:95%;
            background:#ffffff;
            border-radius:18px;
            padding:22px 24px 20px;
            box-shadow:0 18px 45px rgba(0,0,0,.18);
            border:1px solid #f3e4d5;
        }

        h2{
            margin-bottom:4px;
            color:var(--color-text);
            font-size:1.2rem;
        }

        .sub{
            font-size:.9rem;
            color:#6b7280;
            margin-bottom:16px;
        }

        .row-2{
            display:flex;
            gap:10px;
            margin-bottom:10px;
        }

        .field{
            flex:1;
            display:flex;
            flex-direction:column;
            gap:4px;
        }

        label{
            font-size:.8rem;
            color:#4b5563;
        }

        input[type="text"],
        input[type="tel"],
        textarea{
            width:100%;
            padding:8px 10px;
            border-radius:10px;
            border:1px solid #d1d5db;
            font-size:.9rem;
        }

        textarea{
            min-height:70px;
            resize:none;
        }

        input:focus,
        textarea:focus{
            outline:none;
            border-color:var(--color-primary);
            box-shadow:0 0 0 1px rgba(255,75,58,0.3);
        }

        .section-label{
            font-size:.9rem;
            font-weight:600;
            margin:12px 0 6px;
        }

        .pay-options{
            display:flex;
            flex-wrap:wrap;
            gap:8px;
            margin-bottom:8px;
        }

        .pay-pill{
            display:inline-flex;
            align-items:center;
            justify-content:center;
            gap:6px;
            padding:8px 14px;
            border-radius:999px;
            border:1px solid #e5e7eb;
            background:#f9fafb;
            font-size:.78rem;
            color:#374151;
            cursor:pointer;
        }

        .pay-pill input{ margin-right:4px; }

        .note{
            font-size:.78rem;
            color:#6b7280;
            margin-top:4px;
        }

        .total{
            font-size:.9rem;
            font-weight:600;
            margin:10px 0 2px;
        }

        .total-line{
            font-size:.9rem;
            color:#4b5563;
            margin:2px 0;
        }

        .grand-total{
            font-size:1rem;
            font-weight:700;
            margin:8px 0 4px;
        }

        .buttons-row{
            margin-top:14px;
            display:flex;
            gap:10px;
            flex-wrap:wrap;
        }

        .btn-place{
            flex:1;
            padding:9px 0;
            border:none;
            border-radius:999px;
            background-color:var(--color-success);
            color:#ffffff;
            font-size:.9rem;
            cursor:pointer;
            font-weight:600;
            box-shadow:0 4px 10px rgba(34,197,94,0.35);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        .btn-place:hover{
            background-color:#16a34a;
            transform:translateY(-1px);
            box-shadow:0 6px 14px rgba(34,197,94,0.45);
        }

        a.btn-back{
            flex:1;
            text-align:center;
            padding:9px 0;
            border-radius:999px;
            border:1px solid #d4d4d8;
            background:#f3f4f6;
            color:#374151;
            font-size:.9rem;
            font-weight:600;
            text-decoration:none;
            cursor:pointer;
        }

        a.btn-back:hover{
            background:#e5e7eb;
        }
    </style>
</head>
<body>
<div class="card">
    <h2>Delivery &amp; Payment</h2>
    <p class="sub">We&apos;ll use these details to deliver your order.</p>

    <form action="placeOrder" method="post">
        <!-- Basic details -->
        <div class="row-2">
            <div class="field">
                <label>Name</label>
                <input type="text" name="customerName" placeholder="Enter your full name" required>
            </div>
            <div class="field">
                <label>Phone</label>
                <input type="tel" name="customerPhone"
                       placeholder="Enter phone number"
                       pattern="[0-9]{10}" required>
            </div>
        </div>

        <div class="field">
            <label>Delivery address</label>
            <textarea name="deliveryAddress" placeholder="Enter delivery address"></textarea>
        </div>

        <!-- Payment method pills -->
        <div class="section-label">Payment method</div>
        <div class="pay-options">
            <label class="pay-pill">
                <input type="radio" name="paymentMethod" value="Cash on Delivery" checked>
                <span>💵</span>
                <span>Cash on Delivery</span>
            </label>
            <label class="pay-pill">
                <input type="radio" name="paymentMethod" value="Google Pay">
                <img src="images/gpay.png" alt="Google Pay" style="width:35px;height:28px;">

                <span>Google Pay</span>
            </label>
            <label class="pay-pill">
                <input type="radio" name="paymentMethod" value="PhonePe">
                <img src="images/phonepe.png" alt="PhonePe" style="width:35px;height:30px;">

                <span>PhonePe</span>
            </label>
            <label class="pay-pill">
                <input type="radio" name="paymentMethod" value="Paytm">
                                <img src="images/paytm.png" alt="Paytm" style="width:35px;height:30px;">

                <span>Paytm</span>
            </label>
            <label class="pay-pill">
                <input type="radio" name="paymentMethod" value="Card">
                <span>💳</span>
                <span>Credit / Debit Card</span>
            </label>
        </div>

        <p class="note">
            Choose a payment option; you&apos;ll confirm it at delivery / through your UPI app or card.
        </p>

        <p class="total">Items total: ₹<%= String.format("%.2f", subtotal) %></p>
        <p class="total-line">GST (<%= gstRate %>%) : ₹<%= String.format("%.2f", gstAmount) %></p>
        <p class="total-line">Delivery: ₹<%= String.format("%.2f", delivery) %></p>
        <p class="grand-total">Total payable: ₹<%= String.format("%.2f", grandTotal) %></p>

        <div class="buttons-row">
            <button type="submit" class="btn-place">Place Order</button>
            <a href="cart" class="btn-back">Back to Cart</a>
        </div>
    </form>
</div>
</body>
</html>
