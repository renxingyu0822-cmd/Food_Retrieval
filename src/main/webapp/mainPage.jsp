<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Image Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .hero {
            background: linear-gradient(135deg, #1E1E2E, #2D2D42);
            color: white;
            padding: 60px 32px 48px;
            text-align: center;
        }
        .hero h2 { font-size: 28px; font-weight: 300; margin-bottom: 8px; }
        .hero p  { font-size: 14px; color: rgba(255,255,255,0.5); margin-bottom: 28px; }
        .hero .search-form { max-width: 580px; margin: 0 auto; }
        .hero .search-form input { background: rgba(255,255,255,0.12); border-color: rgba(255,255,255,0.2); color: white; }
        .hero .search-form input::placeholder { color: rgba(255,255,255,0.4); }
        .hero .search-form input:focus { background: rgba(255,255,255,0.18); border-color: var(--primary); }

        .cat-section { padding: 32px; }
        .cat-section h3 { font-size: 16px; font-weight: 600; color: var(--text-light); text-transform: uppercase; letter-spacing: 1px; margin-bottom: 20px; }

        .cat-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); gap: 16px; }

        .cat-block {
            background: var(--card-bg);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            overflow: hidden;
            border: 1.5px solid transparent;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .cat-block:hover { border-color: var(--primary); box-shadow: var(--shadow-hover); }

        .cat-header {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 16px;
            text-decoration: none;
            color: var(--text);
            border-bottom: 1px solid var(--border);
            font-weight: 600;
            font-size: 15px;
            transition: color 0.2s;
        }
        .cat-header:hover { color: var(--primary); }
        .cat-header .emoji { font-size: 22px; }

        .sub-list {
            padding: 8px 12px 12px;
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
        }
        .sub-tag {
            display: inline-flex;
            align-items: center;
            padding: 4px 11px;
            font-size: 12px;
            border-radius: 20px;
            background: var(--bg);
            color: var(--text-light);
            text-decoration: none;
            border: 1px solid var(--border);
            transition: background 0.2s, color 0.2s, border-color 0.2s;
        }
        .sub-tag:hover { background: var(--primary); color: white; border-color: var(--primary); }
    </style>
</head>
<body>
<%
    String consumerName = null;
    String consumerId = null;
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("consumerName".equals(cookie.getName())) consumerName = cookie.getValue();
            else if ("consumerId".equals(cookie.getName())) consumerId = cookie.getValue();
        }
    }
    if (consumerName == null || consumerId == null) { response.sendRedirect("loginMain.jsp"); return; }
%>

<header class="site-header">
    <div class="logo">
        <h1>🍜 Food Image Retrieval System</h1>
        <span class="subtitle">Cross-modal Food Image Semantic Retrieval</span>
    </div>
    <div class="header-right">
        <span class="welcome">Hello, <%= consumerName %></span>
        <div class="header-icons">
            <a href="/foodRetrieval/ConsumerPersonalMessageServlet?id=<%= consumerId %>" class="header-icon-btn" title="Profile"><i class="fas fa-user"></i></a>
            <a href="/foodRetrieval/friendListServlet?id=<%= consumerId %>" class="header-icon-btn" title="Friends"><i class="fas fa-user-friends"></i></a>
            <a href="/foodRetrieval/consumerCollectionsServlet?id=<%= consumerId %>" class="header-icon-btn" title="My Favorites"><i class="fas fa-heart"></i></a>
        </div>
    </div>
</header>

<div class="hero">
    <h2>Explore Food, Discover More</h2>
    <p>Enter food name, ingredients or description to search</p>
    <form class="search-form" action="/foodRetrieval/SearchPictureServlet" method="get">
        <input type="text" name="query" placeholder="Search food images, e.g. sushi, salad...">
        <button type="submit"><i class="fas fa-search"></i> Search</button>
    </form>
</div>

<div class="cat-section">
    <h3>Browse Categories</h3>
    <div class="cat-grid">

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=1" class="cat-header"><span class="emoji">🍚</span>Grains</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=1" class="sub-tag">Sushi</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=3" class="sub-tag">Rice</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=4" class="sub-tag">Noodles</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=5" class="sub-tag">Wheat Products</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=6" class="sub-tag">Pasta</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=2" class="sub-tag">Pastry</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=2" class="cat-header"><span class="emoji">🥦</span>Vegetables</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstByFTagServlet?fTag=2" class="sub-tag">全部Vegetables</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=3" class="cat-header"><span class="emoji">🍞</span>Bread</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstBySTagServlet?fTag=3&sTag=1" class="sub-tag">Burger</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=3&sTag=2" class="sub-tag">Toast</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=3&sTag=3" class="sub-tag">Pizza</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=3&sTag=4" class="sub-tag">Pancake</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=5" class="cat-header"><span class="emoji">🍲</span>Soup & Porridge</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstBySTagServlet?fTag=5&sTag=1" class="sub-tag">Soup</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=5&sTag=2" class="sub-tag">Porridge</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=6" class="cat-header"><span class="emoji">🔥</span>BBQ</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstByFTagServlet?fTag=6" class="sub-tag">全部BBQ</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=7" class="cat-header"><span class="emoji">🥚</span>Eggs</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstByFTagServlet?fTag=7" class="sub-tag">全部Eggs</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=8" class="cat-header"><span class="emoji">🍰</span>Desserts</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstBySTagServlet?fTag=8&sTag=1" class="sub-tag">Cake</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=8&sTag=2" class="sub-tag">Ice Cream</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=9" class="cat-header"><span class="emoji">🫘</span>Bean Products</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstByFTagServlet?fTag=9" class="sub-tag">全部Bean Products</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=10" class="cat-header"><span class="emoji">🦐</span>Seafood</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstBySTagServlet?fTag=10&sTag=4" class="sub-tag">Shrimp</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=10&sTag=2" class="sub-tag">Fish</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=10&sTag=3" class="sub-tag">Crab</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=10&sTag=1" class="sub-tag">Shellfish</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=10&sTag=5" class="sub-tag">其他Seafood</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=11" class="cat-header"><span class="emoji">🍟</span>Fried Food</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstByFTagServlet?fTag=11" class="sub-tag">全部Fried Food</a>
            </div>
        </div>

        <div class="cat-block">
            <a href="/foodRetrieval/gstByFTagServlet?fTag=12" class="cat-header"><span class="emoji">🥩</span>Meat</a>
            <div class="sub-list">
                <a href="/foodRetrieval/gstBySTagServlet?fTag=12&sTag=3" class="sub-tag">Pork</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=12&sTag=4" class="sub-tag">Beef</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=12&sTag=5" class="sub-tag">Poultry</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=12&sTag=1" class="sub-tag">Lamb</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=12&sTag=2" class="sub-tag">Offal</a>
                <a href="/foodRetrieval/gstBySTagServlet?fTag=12&sTag=6" class="sub-tag">其他Meat</a>
            </div>
        </div>

    </div>
</div>
<script src="js/global.js"></script>
</body>
</html>
