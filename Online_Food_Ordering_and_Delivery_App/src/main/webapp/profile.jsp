<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,com.model.User,com.model.Address" %>
<%
    User user = (User) request.getAttribute("user");
    List<Address> addresses = (List<Address>) request.getAttribute("addresses");

    String userName  = (user != null && user.getName()  != null) ? user.getName()  : "";
    String userEmail = (user != null && user.getEmail() != null) ? user.getEmail() : "";
    String userMobile = (user != null && user.getMobile() != null) ? user.getMobile() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Profile | FoodExpress</title>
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
            padding:20px 0 40px;
            color:var(--color-text);
        }

        .shell{
            width:90%;
            max-width:1100px;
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

        .nav a{
            text-decoration:none;
            color:#f9fafb;
            font-size:.9rem;
            padding:6px 12px;
            border-radius:999px;
            margin-left:8px;
            background-color:var(--color-nav);
            transition:background-color .2s ease,transform .1s ease;
        }

        .nav a:hover{
            background-color:#2a1c13;
            transform:translateY(-1px);
        }

        .grid{
            display:grid;
            grid-template-columns:minmax(0,3fr) minmax(0,4fr);
            gap:18px;
        }

        .card{
            background:#ffffff;
            border-radius:16px;
            padding:18px 20px;
            box-shadow:0 14px 35px rgba(0,0,0,.12);
        }

        h2{
            font-size:1.3rem;
            color:var(--color-text);
            margin-bottom:6px;
        }

        h3{
            font-size:1.05rem;
            color:var(--color-text);
            margin-bottom:8px;
        }

        .sub{
            font-size:.86rem;
            color:#6b7280;
            margin-bottom:14px;
        }

        .field-row{
            margin-bottom:8px;
            font-size:.9rem;
            color:#374151;
        }

        .label{
            font-weight:600;
            color:#6b7280;
            margin-right:4px;
        }

        input[type=text]{
            width:100%;
            padding:8px 10px;
            border-radius:10px;
            border:1px solid #d1d5db;
            font-size:.9rem;
        }

        input[type=text]:focus{
            outline:none;
            border-color:var(--color-primary);
            box-shadow:0 0 0 1px var(--color-primary);
        }

        .btn{
            padding:8px 16px;
            border-radius:999px;
            border:none;
            background-color:var(--color-primary);
            color:#ffffff;
            font-size:.85rem;
            font-weight:600;
            cursor:pointer;
            box-shadow:0 4px 10px rgba(255,75,58,0.3);
            transition:background-color .2s ease,transform .1s ease,box-shadow .1s ease;
        }

        .btn:hover{
            background-color:#e53b2a;
            transform:translateY(-1px);
            box-shadow:0 6px 14px rgba(255,75,58,0.4);
        }

        .addr-list{
            list-style:none;
            margin-top:6px;
        }

        .addr-item{
            padding:8px 10px;
            border-radius:10px;
            background:#FFF4E0;
            margin-bottom:8px;
            font-size:.88rem;
            color:#374151;
            border:1px solid #f3e4d5;
        }

        .addr-label{
            font-weight:600;
            color:var(--color-text);
        }

        .pill{
            display:inline-block;
            margin-left:6px;
            padding:1px 7px;
            border-radius:999px;
            background:#dcfce7;
            font-size:.7rem;
            color:#15803d;
        }

        .addr-actions{
            margin-top:4px;
            font-size:.8rem;
        }

        .small-btn{
            border:none;
            background:#e5e7eb;
            color:#111827;
            padding:3px 8px;
            border-radius:999px;
            font-size:.75rem;
            cursor:pointer;
        }

        .small-btn:hover{
            background:#d1d5db;
        }

        /* link styled as button */
        .link-btn{
            display:inline-block;
            padding:8px 16px;
            border-radius:999px;
            border:1px solid #e5e7eb;
            background:#ffffff;
            color:#374151;
            font-size:.85rem;
            font-weight:600;
            text-decoration:none;
            cursor:pointer;
        }

        .link-btn:hover{
            background:#f3f4f6;
        }

        @media(max-width:768px){
            .grid{
                grid-template-columns:1fr;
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

    <div class="grid">
        <!-- left: user info -->
        <div class="card">
            <h2>Your profile</h2>
            <p class="sub">Keep your details updated so delivery partners can reach you easily.</p>

            <div class="field-row">
                <span class="label">Name:</span>
                <span><%= userName %></span>
            </div>
            <div class="field-row">
                <span class="label">Email:</span>
                <span><%= userEmail %></span>
            </div>

            <form action="profile" method="post" style="margin-top:10px;">
                <input type="hidden" name="formType" value="mobile">
                <div class="field-row">
                    <span class="label">Mobile:</span>
                </div>
                <input type="text" name="mobile"
                       placeholder="Add your contact number"
                       value="<%= userMobile %>">
                <div style="margin-top:8px;">
                    <button type="submit" class="btn">Save mobile</button>
                </div>
            </form>
        </div>

        <!-- right: addresses -->
        <div class="card">
            <h2>Delivery addresses</h2>
            <p class="sub">Save your home or work address and pick one quickly at checkout.</p>

            <ul class="addr-list">
            <% if (addresses != null && !addresses.isEmpty()) {
                   for (Address a : addresses) { %>
                <li class="addr-item">
                    <span class="addr-label"><%= a.getLabel() %></span>
                    <% if (a.isDefaultAddress()) { %>
                        <span class="pill">Default</span>
                    <% } %>
                    <br>
                    <%= a.getLine1() %>
                    <% if (a.getLine2() != null && !a.getLine2().isEmpty()) { %>,
                        <%= a.getLine2() %>
                    <% } %>,
                    <%= a.getCity() %>, <%= a.getState() %> - <%= a.getPincode() %>
                    <div class="addr-actions">
                    <% if (!a.isDefaultAddress()) { %>
                        <form action="profile" method="post" style="display:inline;">
                            <input type="hidden" name="formType" value="setDefault">
                            <input type="hidden" name="addressId" value="<%= a.getId() %>">
                            <button type="submit" class="small-btn">Make default</button>
                        </form>
                    <% } %>
                    </div>
                </li>
            <% } } else { %>
                <li class="addr-item">No addresses saved yet. Add one below.</li>
            <% } %>
            </ul>

            <h3 style="margin-top:10px;">Add new address</h3>
            <form action="profile" method="post">
                <input type="hidden" name="formType" value="address">

                <input type="text" name="label" placeholder="Label (Home / Work)"
                       value="Home" style="margin-bottom:6px;"><br>
                <input type="text" name="line1" placeholder="Address line 1" required
                       style="margin-bottom:6px;"><br>
                <input type="text" name="line2" placeholder="Address line 2"
                       style="margin-bottom:6px;"><br>
                <input type="text" name="city" placeholder="City" required
                       style="margin-bottom:6px;"><br>
                <input type="text" name="state" placeholder="State" required
                       style="margin-bottom:6px;"><br>
                <input type="text" name="pincode" placeholder="Pincode" required
                       style="margin-bottom:6px;"><br>
                <label style="font-size:.85rem;color:#374151;">
                    <input type="checkbox" name="makeDefault" style="margin-right:4px;">
                    Make this my default address
                </label>
                <div style="margin-top:8px;">
                    <button type="submit" class="btn">Save address</button>
                </div>
            </form>
        </div>
    </div>

    <p style="margin-top:16px;text-align:center;">
        <a href="restaurants" class="link-btn">← Back to restaurants</a>
    </p>
</div>
</body>
</html>
