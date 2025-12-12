🍽️ FoodExpress – Online Food Ordering & Delivery Web App

A full-stack Java web application built using JSP, Servlets & MySQL

🚀 Overview

FoodExpress is a modern online food ordering and delivery web application built as a Java Dynamic Web Project using JSP, Servlets, JDBC, and MySQL.
It delivers a complete real-world flow—from browsing restaurants to placing an order—wrapped in an attractive modern UI with gradients, glass-style cards, and a clean layout.

The application is ideal as a portfolio project to showcase full-stack development skills (Java + SQL + Web).

✨ Key Features
🔹 End-to-End User Flow
Welcome → Login/Register → Browse Restaurants → View Menu → Cart → Checkout 
→ Payment → Order Success → Order History & Profile

🌟 UI & UX

Modern cherry-red ↔ warm cream gradient welcome screen

Logo + emoji branding

Gradient text headings (purple → white)

Transparent “crystal” cards with soft golden glow

Responsive restaurant and menu cards

Clean, flat-color palette

Integrated favicon & brand logo

🧾 Core Functionalities

🔐 Authentication (Register/Login using JSP + Servlets)

🏬 Restaurant Listing (Cards with name, cuisine, rating, image)

🍜 Menu Display by Restaurant

🛒 Cart Management

Add/Remove items

Update quantity

💳 Checkout + Payment UI

📦 Order Success Screen

📚 Order History

👤 User Profile Management

🔍 Search restaurants & dishes

🧱 Tech Stack
🎨 Frontend

HTML5

CSS3

JSP

Basic JavaScript

⚙️ Backend

Java (JDK 8+)

JSP + Servlets (MVC Pattern)

JDBC

🗄️ Database

MySQL (foodmania database)

🔧 Tools & Server

Apache Tomcat 9+

Eclipse IDE

MySQL Workbench

Git & GitHub

📁 Project Structure
Online_Food_Ordering_and_Delivery_App/
│
├── Java Resources/
│   └── src/main/java/
│       ├── com.DAO/            # DAO Interfaces
│       ├── com.DAOImpl/        # JDBC Implementations
│       ├── com.model/          # POJOs (User, Restaurant, MenuItem, etc.)
│       ├── com.Servlet/        # All Servlets
│       └── com.util/           # DBConnection utility
│
├── WebContent/
│   ├── META-INF/
│   ├── WEB-INF/
│   │   └── web.xml
│   ├── images/                 # Logos, food images, backgrounds
│   ├── Foodexpress.css         # Global styling with CSS variables
│   ├── *.jsp                   # All JSP pages
│   └── favicon.ico
│
└── README.md

🛢️ Database Schema (MySQL – foodmania)
✔️ users

| id | name | email | password | phone | address |

✔️ restaurants

| id | name | cuisine | rating | description | image |

✔️ menu_items

| id | restaurant_id | name | price | description | image |

✔️ orders

| id | user_id | total_amount | address | status | created_at |

✔️ order_items

| order_id | menu_item_id | quantity | price |

⚙️ DB Connection Configuration

In com.util.DBConnection:

private static final String URL = "jdbc:mysql://localhost:3306/foodmania";
private static final String USER = "your_mysql_username";
private static final String PASSWORD = "your_mysql_password";


Ensure mysql-connector-java.jar is added in:

/WebContent/WEB-INF/lib

▶️ Run the Project
1. Import into Eclipse
File → Import → Existing Projects into Workspace

2. Configure Tomcat Server

Add Apache Tomcat 9+

Add project to server

Start server

3. Access the App
http://localhost:8080/Online_Food_Ordering_and_Delivery_App

🧭 User Flow Diagram
          ┌──────────┐
          │ Welcome  │
          └────┬─────┘
               ↓
      ┌────────────────┐
      │ Login/Register │
      └───────┬────────┘
              ↓
    ┌─────────────────────┐
    │ Restaurant Listing  │
    └────────┬────────────┘
             ↓
     ┌──────────────────┐
     │ Menu by Restaurant│
     └─────────┬─────────┘
               ↓
         ┌──────────┐
         │   Cart    │
         └─────┬─────┘
               ↓
      ┌────────────────┐
      │   Checkout     │
      └───────┬────────┘
              ↓
      ┌───────────────┐
      │   Payment     │
      └──────┬────────┘
             ↓
    ┌─────────────────────┐
    │   Order Success     │
    └─────────────────────┘

🎨 UI Highlights

🍒 Cherry-Red → Cream gradient hero screen

🎭 Gradient text headings (purple → white)

🪟 Crystal-clear glass cards (no blur, golden glow on hover)

🟩 Lime green action buttons

⚫ Charcoal black & dark brown contrast

🖼️ Full responsive layout for all screens

🛠️ Future Enhancements

🔐 Admin panel (CRUD on restaurants, menus, orders)

⭐ Ratings & reviews

🔎 Filters (price, cuisine, rating)

📱 Push notifications for order tracking

🔄 Spring Boot microservice version (optional upgrade)

💳 Real payment gateway integration

🛡️ Password hashing & validation improvements

📌 Why this Project is Recruiter-Friendly

✔ Demonstrates full-stack Java skills
✔ Realistic industry-style architecture
✔ Clear MVC separation using DAO, Models, Servlets
✔ Well-designed UI (great for portfolio)
✔ Database design + SQL integration
✔ Clean, scalable code structure
✔ Deployment-ready on Tomcat

🙌 Contributions

Feel free to fork this project and contribute!

📬 Contact

Developer: Shiva Narayanan S
📧 Email: shivaanalyst05@gmail.com
🔗 LinkedIn: https://www.linkedin.com/in/shiva-narayanan05/
