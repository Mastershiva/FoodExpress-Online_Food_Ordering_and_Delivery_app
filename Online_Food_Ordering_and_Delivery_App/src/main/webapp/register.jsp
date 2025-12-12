<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String redirect = request.getParameter("redirect");
    if (redirect == null) redirect = "";
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register | FoodExpress</title>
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
            background-color:var(--color-bg);
        }

        .card{
            width:380px;
            background:#ffffff;
            border-radius:16px;
            padding:26px 26px 20px;
            box-shadow:0 18px 45px rgba(0,0,0,.18);
            border:1px solid #f3e4d5;
        }

        h1{
            font-size:1.4rem;
            margin-bottom:4px;
            color:var(--color-text);
        }

        .sub{
            font-size:.86rem;
            color:#6b7280;
            margin-bottom:18px;
        }

        label{
            font-size:.85rem;
            color:#4b5563;
            display:block;
            margin-bottom:4px;
        }

        input{
            width:100%;
            padding:8px 10px;
            border-radius:8px;
            border:1px solid #d1d5db;
            font-size:.9rem;
            margin-bottom:12px;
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
            box-shadow:0 4px 10px rgba(255,75,58,0.3);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        button:hover{
            background-color:#e53b2a;
            transform:translateY(-1px);
            box-shadow:0 6px 14px rgba(255,75,58,0.4);
        }

        .bottom{
            margin-top:10px;
            font-size:.82rem;
            color:#6b7280;
            text-align:center;
        }

        .bottom a{
            color:var(--color-nav);
            text-decoration:none;
            font-weight:500;
        }

        .bottom a:hover{
            text-decoration:underline;
        }

        .err{
            font-size:.8rem;
            color:#dc2626;
            margin-bottom:6px;
        }
    </style>
</head>
<body>
<div class="card">
    <h1>Create account</h1>
    <p class="sub">Sign up to start ordering from nearby restaurants.</p>

    <% if (error != null) { %>
        <div class="err"><%= error %></div>
    <% } %>

    <form action="register" method="post">
        <!-- keep target page (like checkout) through registration -->
        <input type="hidden" name="redirect" value="<%= redirect %>">

        <label>Name</label>
        <input type="text" name="name" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Register</button>
    </form>

    <div class="bottom">
        Already have an account?
        <a href="login?<%= redirect.isEmpty() ? "" : ("redirect=" + redirect) %>">Login</a>
    </div>
</div>
</body>
</html>
