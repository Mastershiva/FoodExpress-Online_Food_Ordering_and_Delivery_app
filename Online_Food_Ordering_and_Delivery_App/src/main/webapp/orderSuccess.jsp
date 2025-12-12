<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Integer orderId       = (Integer) request.getAttribute("orderId");
    String method         = (String) request.getAttribute("paymentMethod");
    Double total          = (Double) request.getAttribute("total");

    String customerName   = (String) request.getAttribute("customerName");
    String customerPhone  = (String) request.getAttribute("customerPhone");
    String customerAddr   = (String) request.getAttribute("customerAddress");

    // store in session so DownloadInvoiceServlet can read them easily
    session.setAttribute("customerName",   customerName);
    session.setAttribute("customerPhone",  customerPhone);
    session.setAttribute("customerAddress",customerAddr);
    session.setAttribute("paymentMethod",  method);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Placed | FoodExpress</title>
    <style>
        :root {
            --color-primary: #FF4B3A;
            --color-secondary: #32C36C;
            --color-bg: #FFF7E6;
            --color-text: #222222;
        }

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:system-ui,"Segoe UI",Arial,sans-serif;
        }

        body{
            min-height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            background-color:var(--color-bg);
            padding:20px;
            color:var(--color-text);
        }

        .card{
            width:520px;
            max-width:95%;
            background:#ffffff;
            border-radius:20px;
            padding:26px 26px 24px;
            box-shadow:0 22px 55px rgba(0,0,0,.18);
            text-align:center;
            border:1px solid #f3e4d5;
        }

        h2{
            margin-bottom:8px;
            color:var(--color-text);
            font-size:1.6rem;
        }

        .msg-sub{
            margin-bottom:16px;
            color:#6b7280;
            font-size:.95rem;
        }

        .info{
            margin-bottom:4px;
            font-size:.95rem;
            color:#4b5563;
        }

        .label{
            color:#6b7280;
        }

        .strong{
            font-weight:600;
            color:var(--color-text);
        }

        .amount{
            font-weight:700;
        }

        .mini-title{
            margin-top:12px;
            font-size:.9rem;
            font-weight:600;
        }

        .mini-line{
            font-size:.88rem;
            color:#6b7280;
        }

        .buttons-row{
            margin-top:20px;
            display:flex;
            flex-wrap:wrap;
            gap:10px;
            justify-content:center;
        }

        .btn-primary{
            flex:1;
            min-width:200px;
            padding:10px 0;
            border-radius:999px;
            border:none;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:.95rem;
            font-weight:600;
            cursor:pointer;
            text-decoration:none;
            box-shadow:0 4px 12px rgba(255,75,58,0.35);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        .btn-primary:hover{
            background-color:#E53B2A;
            transform:translateY(-1px);
            box-shadow:0 6px 18px rgba(255,75,58,0.45);
        }

        .btn-secondary{
            flex:1;
            min-width:200px;
            padding:10px 0;
            border-radius:999px;
            border:1px solid #d4d4d8;
            background:#f3f4f6;
            color:#374151;
            font-size:.9rem;
            font-weight:600;
            text-decoration:none;
            cursor:pointer;
        }

        .btn-secondary:hover{
            background:#e5e7eb;
        }
    </style>
</head>
<body>
<div class="card">
    <h2>Thank you! Your order has been placed.</h2>
    <p class="msg-sub">Your food is being prepared. You&apos;ll receive updates soon.</p>

    <p class="info">
        <span class="label">Order ID:</span>
        <span class="strong"><%= orderId %></span>
    </p>
    <p class="info">
        <span class="label">Payment method:</span>
        <span class="strong"><%= method %></span>
    </p>
    <p class="info">
        <span class="label">Total amount:</span>
        <span class="amount">₹<%= String.format("%.2f", total) %></span>
    </p>

    <p class="mini-title">Delivery details</p>
    <p class="mini-line">
        <%= customerName != null ? customerName : "" %>
        <% if (customerPhone != null && !customerPhone.isEmpty()) { %>
            • <%= customerPhone %>
        <% } %>
    </p>
    <p class="mini-line"><%= customerAddr != null ? customerAddr : "" %></p>

    <div class="buttons-row">
        <a href="restaurants" class="btn-primary">Continue browsing restaurants</a>
        <a href="downloadInvoice?orderId=<%= orderId %>" class="btn-secondary">
            Download invoice
        </a>
    </div>
</div>
</body>
</html>
