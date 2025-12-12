<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome | FoodExpress</title>
     <link rel="icon" type="image/png" href="/images/food-delivery.png">
     
    <style>
        :root {
            --color-primary: #FF4B3A;
            --color-bg: #FFF3F7;
            --color-text: #222222;
        }

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:system-ui,"Segoe UI",Arial,sans-serif;
        }

        html,body{
            height:100%;
        }

        body{
            min-height:100vh;
            background:
                linear-gradient(180deg,rgba(255,255,255,0.3) 0%, rgba(255,243,247,0.3) 40%, rgba(251,209,255,0.3) 100%),
                url("https://images.pexels.com/photos/958545/pexels-photo-958545.jpeg?auto=compress&cs=tinysrgb&w=1600");
            background-size:cover;
            background-position:center;
            background-attachment:fixed;
            display:flex;
            align-items:center;
            justify-content:center;
        }

        .shell{
            width:100%;
            max-width:960px;
            min-height:80vh;
            padding:32px 24px;
            display:flex;
            align-items:center;
            justify-content:center;
        }

        .card{
            width:100%;
            max-width:520px;
            padding:28px 26px 26px;
            border-radius:32px;
            margin:auto;

            /* crystal transparent with golden glow */
            background:rgba(0,0,0,0);
            backdrop-filter:blur(5px);
            -webkit-backdrop-filter:none;

            color:#ffffff;
            display:flex;
            flex-direction:column;
            align-items:center;

            border:1px solid rgba(255,215,128,0.9);
            box-shadow:
                0 0 26px rgba(255,215,128,0.7),
                0 24px 60px rgba(0,0,0,0.35);
        }

        .app-head{
            text-align:center;
            margin-bottom:18px;
        }

        .app-name{
            font-size:2.6rem;
            font-weight:900;
            letter-spacing:0.04em;
            color:#FFFFFF;
        }

        .app-sub{
            font-size:1.8rem;
            font-weight:900;
            color:#001F3D;
        }

        .food-img-wrap{
            width:230px;
            height:230px;
            border-radius:999px;
            background:#ffffff;
            margin:6px auto 22px;
            display:flex;
            align-items:center;
            justify-content:center;
            box-shadow:0 18px 40px rgba(0,0,0,0.35);
        }

        .food-img-wrap img{
            width:90%;
            height:90%;
            object-fit:cover;
            border-radius:999px;
        }

        .card-title{
            font-size:2.1rem;
            font-weight:900;
            text-align:center;
            margin-bottom:8px;
             background: linear-gradient(90deg, #FF3838, #FEEAC9);  /* purple to white */
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
        }

        .card-sub{
            font-size:1.05rem;
            font-weight:600;
            line-height:1.6;
            text-align:center;
            max-width:380px;
            margin:0 auto 22px;
            color:#FDE68A;
        }

        .dots{
            display:flex;
            justify-content:center;
            gap:6px;
            margin-bottom:22px;
        }

        .dot{
            width:18px;
            height:4px;
            border-radius:999px;
            background:#FFE082;
        }

        .dot.inactive{
            width:6px;
            background:rgba(255,255,255,0.65);
        }

        .btn-get-started{
            width:100%;
            max-width:260px;
            padding:12px 0;
            border-radius:999px;
            border:none;
            background:#2B0B55;
            color:#ffffff;
            font-size:1rem;
            font-weight:700;
            letter-spacing:.05em;
            text-transform:uppercase;
            text-decoration:none;
            cursor:pointer;
            text-align:center;
            box-shadow:0 16px 40px rgba(0,0,0,0.45);
            transition:transform .12s ease,box-shadow .12s ease,background .15s ease;
        }

        .btn-get-started:hover{
            background:#210846;
            transform:translateY(-3px);
            box-shadow:0 20px 52px rgba(0,0,0,0.5);
        }

        .footer-note{
            margin-top:14px;
            font-size:.85rem;
            color:rgba(255,255,255,0.9);
            text-align:center;
        }

        @media (max-width:768px){
            .shell{
                padding:18px 16px;
            }
            .card{
                max-width:100%;
                border-radius:28px;
                padding:24px 20px 22px;
            }
            .food-img-wrap{
                width:190px;
                height:190px;
                margin-bottom:18px;
            }
            .app-name{
                font-size:2.3rem;
            }
            .card-title{
                font-size:1.7rem;
               
            }
            .card-sub{
                font-size:1rem;
            }
        }

        @media (min-width:1200px){
            .card{
                max-width:600px;
                padding:34px 30px 30px;
            }
            .food-img-wrap{
                width:260px;
                height:260px;
            }
            .card-title{
                font-size:2.2rem;
                
                
            }
        }
        .app-name{
    font-size:2.6rem;
    font-weight:900;
    letter-spacing:0.04em;
    background:linear-gradient(135deg, #D2042D 0%, #FFFDD0 50%, #D2042D 40%);
    -webkit-background-clip:text;
    background-clip:text;
    color:transparent;
}
.app-emoji {
    font-size: 2rem;      /* adjust to match text size */
    line-height: 1;
    color: inherit;       /* or set a fixed color like #222 */
}
    </style>
</head>
<body>
<div class="shell">
    <div class="card">
        <div class="app-head">
        <span class="app-emoji">&#127843;</span>
            <span class="app-name"> FoodExpress </span>
            <span class="app-emoji">&#128642;</span>
            <div class="app-sub">Food Delivery From Restaurants</div>
        </div>

        <div class="food-img-wrap">
            <img src="https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg?auto=compress&cs=tinysrgb&w=600"
                 alt="Delicious pasta">
        </div>

        <div class="card-title">Great taste, great sensation</div>
        <p class="card-sub">
            Explore curated restaurants and mouth‑watering dishes, delivered hot and fresh right to your doorstep.
        </p>

        <div class="dots">
            <div class="dot"></div>
            <div class="dot inactive"></div>
            <div class="dot inactive"></div>
        </div>

        <a href="restaurants" class="btn-get-started">Get Started</a>

        <p class="footer-note">Tap to start ordering your favourite food with FoodExpress.</p>
    </div>
</div>
</body>
</html>
