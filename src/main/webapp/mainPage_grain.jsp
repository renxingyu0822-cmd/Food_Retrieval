<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Grains — Food Image Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .sub-nav {
            background: white;
            padding: 12px 32px;
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            border-bottom: 1px solid var(--border);
        }
        .sub-pill {
            padding: 6px 16px;
            font-size: 13px;
            border-radius: 20px;
            text-decoration: none;
            background: var(--bg);
            color: var(--text-light);
            border: 1.5px solid var(--border);
            transition: all 0.2s;
            font-family: inherit;
        }
        .sub-pill:hover { background: var(--primary); color: white; border-color: var(--primary); }
        .sub-pill.active { background: var(--primary); color: white; border-color: var(--primary); }
        .sub-pill.all-pill.active { background: var(--nav-bg); border-color: var(--nav-bg); }

        .image-card img { height: 200px; }
        .image-label {
            padding: 8px 12px;
            font-size: 13px;
            color: var(--text-light);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            border-top: 1px solid var(--border);
            background: white;
        }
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
    Integer currentSTag = (Integer) request.getAttribute("currentSTag");
    if (currentSTag == null) currentSTag = -1;
%>

<header class="site-header">
    <div class="logo">
        <h1><a href="mainPage.jsp" style="color:white;text-decoration:none;">🍜 Food Image Retrieval System</a></h1>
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

<div class="search-section">
    <form class="search-form" action="/foodRetrieval/SearchPictureServlet" method="get">
        <input type="text" name="query" placeholder="Search food images...">
        <button type="submit"><i class="fas fa-search"></i> Search</button>
    </form>
</div>

<nav class="category-nav">
    <a href="/foodRetrieval/gstByFTagServlet?fTag=1">Grains</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=2">Vegetables</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=3">Bread</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=5">Soup & Porridge</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=6">BBQ</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=7">Eggs</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=8">Desserts</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=9">Bean Products</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=10">Seafood</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=11">Fried Food</a>
    <a href="/foodRetrieval/gstByFTagServlet?fTag=12">Meat</a>
</nav>

<div class="sub-nav">
        <a href="/foodRetrieval/gstByFTagServlet?fTag=1" class="sub-pill all-pill">All</a>
        <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=1" class="sub-pill">Sushi</a>
        <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=3" class="sub-pill">Rice</a>
        <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=4" class="sub-pill">Noodles</a>
        <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=5" class="sub-pill">Wheat Products</a>
        <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=6" class="sub-pill">Pasta</a>
        <a href="/foodRetrieval/gstBySTagServlet?fTag=1&sTag=2" class="sub-pill">Pastry</a>
    </div>

<div class="image-grid">
    <c:forEach items="${result}" var="r">
        <div class="image-card">
            <img src="${r.imageData}" alt="${r.displayName}">
            <div class="image-label">${r.displayName}</div>
            <div class="image-card-actions">
                <a href="/foodRetrieval/consumerAddCollectionsServlet?imageId=${r.imageId}&consumerId=<%= consumerId %>" class="action-btn" title="Save"><i class="fas fa-heart"></i></a>
                <a href="/foodRetrieval/consumerChooseFriendServlet?imageId=${r.imageId}&consumerId=<%= consumerId %>" class="action-btn" title="Share with friend"><i class="fas fa-share"></i></a>
            </div>
        </div>
    </c:forEach>
    <c:if test="${empty result}">
        <div class="empty-state" style="grid-column:1/-1;">
            <i class="fas fa-utensils"></i>
            <p>No images in this category</p>
        </div>
    </c:if>
</div>

<script>
(function() {
    var sTag = '<%= currentSTag %>';
    document.querySelectorAll('.sub-pill').forEach(function(p) {
        var href = p.getAttribute('href') || '';
        if (sTag === '-1' && p.classList.contains('all-pill')) p.classList.add('active');
        else if (href.includes('sTag=' + sTag) && sTag !== '-1') p.classList.add('active');
    });
})();
</script>
<script src="js/global.js"></script>
</body>
</html>
