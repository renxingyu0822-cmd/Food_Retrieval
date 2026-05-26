
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Results — Food Image Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .results-header {
            padding: 24px 32px 0;
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 16px;
            border-radius: var(--radius-sm);
            background: var(--card-bg);
            border: 1.5px solid var(--border);
            color: var(--text-light);
            font-size: 13px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
            font-family: inherit;
        }
        .back-btn:hover { border-color: var(--primary); color: var(--primary); }
        .breadcrumb {
            font-size: 13px;
            color: var(--text-light);
        }
        .breadcrumb span { color: var(--text); font-weight: 500; }
        .results-title {
            padding: 12px 32px 20px;
            font-size: 18px;
            font-weight: 600;
            color: var(--text);
        }
        .results-title small {
            font-size: 13px;
            font-weight: 400;
            color: var(--text-light);
            margin-left: 8px;
        }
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
        .no-results {
            grid-column: 1 / -1;
            text-align: center;
            padding: 60px 32px;
            color: var(--text-light);
        }
        .no-results i { font-size: 48px; margin-bottom: 16px; display: block; opacity: 0.3; }
        .no-results p { font-size: 16px; }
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
    String query = (String) request.getAttribute("query");
    if (query == null) query = "";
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
        <input type="text" name="query" value="<%= query %>" placeholder="Search food images...">
        <button type="submit"><i class="fas fa-search"></i> Search</button>
    </form>
</div>

<div class="results-header">
    <button class="back-btn" onclick="history.back()"><i class="fas fa-arrow-left"></i> Back</button>
    <div class="breadcrumb">Home &rsaquo; <span>Search results for &ldquo;<%= query %>&rdquo;</span></div>
</div>

<div class="results-title">
    Search Results
    <small>${empty paths ? 'No results found' : ''}</small>
</div>

<div class="image-grid" style="padding: 0 32px 32px;">
    <c:forEach items="${paths}" var="path">
        <div class="image-card">
            <img src="${path}" alt="Result">
            <div class="image-label">${path}</div>
            <div class="image-card-actions">
                <a href="/foodRetrieval/consumerAddCollectionsServlet?imageId=${path}&consumerId=<%= consumerId %>" class="action-btn" title="Save"><i class="fas fa-heart"></i></a>
                <a href="/foodRetrieval/consumerChooseFriendServlet?imageId=${path}&consumerId=<%= consumerId %>" class="action-btn" title="Share with friend"><i class="fas fa-share"></i></a>
            </div>
        </div>
    </c:forEach>
    <c:if test="${empty paths}">
        <div class="no-results">
            <i class="fas fa-search"></i>
            <p>No images found for &ldquo;<%= query %>&rdquo;. Try different keywords.</p>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.js"></script>
<script src="js/global.js"></script>
</body>
</html>
