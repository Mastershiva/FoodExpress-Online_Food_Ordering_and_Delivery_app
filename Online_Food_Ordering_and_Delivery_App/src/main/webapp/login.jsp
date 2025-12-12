<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String redirect = (String) request.getAttribute("redirect");
    if (redirect == null) redirect = "";
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | FoodExpress</title>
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
            display:flex;
            align-items:center;
            justify-content:center;
            padding:20px;
            color:#f9fafb;
            background:
                linear-gradient(135deg,rgba(34,34,34,0.7),rgba(62,42,30,0.85)),
                url("images/LoginBG.jpg") center/cover no-repeat;
        }

        .wrapper{
            width:380px;
        }

        .brand-box{
            text-align:center;
            margin-bottom:16px;
        }

        .brand-title{
            font-size:1.8rem;
            font-weight:700;
            color:var(--color-primary);
        }

        .brand-sub{
            font-size:.9rem;
            color:#fef3c7;
        }

        .card{
            background:rgba(34,34,34,0.92);
            border-radius:18px;
            padding:22px 22px 18px;
            box-shadow:0 18px 45px rgba(0,0,0,.7);
            color:#f9fafb;
            border:1px solid rgba(255,255,255,0.06);
        }

        h1{
            font-size:1.3rem;
            margin-bottom:4px;
        }

        .sub{
            font-size:.86rem;
            color:#d1d5db;
            margin-bottom:18px;
        }

        label{
            font-size:.85rem;
            color:#e5e7eb;
            display:block;
            margin-bottom:4px;
        }

        input{
            width:100%;
            padding:9px 11px;
            border-radius:10px;
            border:1px solid #4b5563;
            font-size:.9rem;
            margin-bottom:12px;
            background:#111827;
            color:#f9fafb;
        }

        input:focus{
            outline:none;
            border-color:var(--color-primary);
            box-shadow:0 0 0 1px var(--color-primary);
        }

        button{
            width:100%;
            padding:9px 0;
            border:none;
            border-radius:999px;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:.95rem;
            cursor:pointer;
            font-weight:600;
            box-shadow:0 4px 10px rgba(255,75,58,0.35);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        button:hover{
            background-color:#e53b2a;
            transform:translateY(-1px);
            box-shadow:0 6px 14px rgba(255,75,58,0.45);
        }

        .bottom{
            margin-top:10px;
            font-size:.82rem;
            color:#e5e7eb;
            text-align:center;
        }

        .bottom a{
            color:#facc15;
            text-decoration:none;
            font-weight:500;
        }

        .bottom a:hover{
            text-decoration:underline;
        }

        .err{
            font-size:.8rem;
            color:#fecaca;
            margin-bottom:6px;
        }
    </style>
</head>
<body>
<div class="wrapper">
    <div class="brand-box">
        <div class="brand-title">🍕 FoodExpress</div>
        <div class="brand-sub">Order delicious food from your favourite restaurants</div>
    </div>

    <div class="card">
        <h1>Welcome back</h1>
        <p class="sub">Login to continue ordering your favourites.</p>

        <% if (error != null) { %>
            <div class="err"><%= error %></div>
        <% } %>

        <form action="login" method="post">
            <input type="hidden" name="redirect" value="<%= redirect %>">

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">Login</button>
        </form>

        <div class="bottom">
            New here?
            <a href="register.jsp<%= redirect.isEmpty() ? "" : ("?redirect=" + redirect) %>">
                Create an account
            </a>
        </div>
    </div>
</div>
</body>
</html>
