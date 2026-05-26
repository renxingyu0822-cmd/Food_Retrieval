<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Favorites — 食品检索系统</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%
    String consumerName = null;
    String consumerId = null;
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("consumerName".equals(cookie.getName())) {
                consumerName = cookie.getValue();
            } else if ("consumerId".equals(cookie.getName())) {
                consumerId = cookie.getValue();
            }
        }
    }
    if (consumerName == null || consumerId == null) {
        response.sendRedirect("loginMain.jsp"); return;
    }
%>

<header class="site-header">
    <div class="logo">
        <h1><a href="mainPage.jsp" style="color:white;text-decoration:none;">🍜 Food Image Retrieval System</a></h1>
    </div>
    <div class="header-right">
        <span class="welcome">Hello, <%= consumerName %></span>
        <div class="header-icons">
            <a href="mainPage.jsp" class="header-icon-btn" title="Back to Home"><i class="fas fa-home"></i></a>
        </div>
    </div>
</header>

<div style="padding: 28px 32px 0;">
    <a href="mainPage.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Home</a>
    <div class="page-title">My Favorites</div>
    <div class="page-subtitle">Your saved food images</div>
</div>

<div class="image-grid">
    <c:forEach items="${result}" var="r">
        <div class="image-card">
            <img src="${r.imageData}" alt="Saved image">
            <div class="image-card-actions">
                <a href="/foodRetrieval/consumerDeleteCollectionsServlet?imageId=${r.imageId}&consumerId=<%= consumerId %>"
                   class="action-btn danger" title="Remove"><i class="fas fa-trash"></i></a>
            </div>
        </div>
    </c:forEach>
    <c:if test="${empty result}">
        <div class="empty-state" style="grid-column:1/-1;">
            <i class="fas fa-heart"></i>
            <p>No saved images yet</p>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.js"></script>
<script>
    <c:if test="${repeat == 1}">
    Swal.fire({ icon: 'warning', title: 'Notice', text: 'Already in favorites', confirmButtonText: 'OK' });
    </c:if>
    <c:if test="${repeat == 0}">
    Swal.fire({ icon: 'success', title: 'Saved', confirmButtonText: 'OK' });
    </c:if>
    <c:if test="${delete == 1}">
    Swal.fire({ icon: 'success', title: 'Removed', confirmButtonText: 'OK' });
    </c:if>
</script>
<script src="js/global.js"></script>
</body>
</html>
