<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,com.model.Order" %>
<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders | FoodExpress</title>
    <style>
        body{font-family:system-ui,"Segoe UI",Arial,sans-serif;background:#f9fafb;margin:0;padding:20px;}
        .wrap{max-width:900px;margin:0 auto;background:#fff;border-radius:12px;padding:18px 20px;
              box-shadow:0 12px 30px rgba(0,0,0,.12);}
        h2{margin-bottom:10px;}
        table{width:100%;border-collapse:collapse;font-size:14px;}
        th,td{border:1px solid #e5e7eb;padding:8px 10px;text-align:left;}
        th{background:#f3f4f6;}
        .right{text-align:right;}
        .status{font-weight:600;}
        a.btn{display:inline-block;margin-top:12px;padding:8px 14px;border-radius:999px;
             background:#FF4B3A;color:#fff;text-decoration:none;font-size:.9rem;}
    </style>
</head>
<body>
<div class="wrap">
    <h2>My Orders</h2>

    <%
        if (orders == null || orders.isEmpty()) {
    %>
        <p>You have not placed any orders yet.</p>
    <%
        } else {
    %>
    <table>
        <thead>
        <tr>
            <th>Order ID</th>
            <th>Date / Time</th>
            <th>Payment</th>
            <th>Status</th>
            <th class="right">Total (₹)</th>
        </tr>
        </thead>
        <tbody>
        <%
            for (Order o : orders) {
        %>
        <tr>
            <td><%= o.getId() %></td>
            <td><%= o.getOrderDate() %></td>
            <td><%= o.getPaymentMethod() %></td>
            <td class="status"><%= o.getStatus() %></td>
            <td class="right"><%= String.format("%.2f", o.getTotalAmount()) %></td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <%
        }
    %>

    <a href="restaurants" class="btn">Browse restaurants</a>
</div>
</body>
</html>
