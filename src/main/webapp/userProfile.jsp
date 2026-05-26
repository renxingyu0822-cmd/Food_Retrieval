<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile — Food Image Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .avatar-wrap { position: relative; flex-shrink: 0; width: 72px; height: 72px; }
        .avatar-img  { width: 72px; height: 72px; border-radius: 50%; object-fit: cover; border: 2px solid var(--border); display: block; }
        .avatar-letter {
            width: 72px; height: 72px; border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            display: flex; align-items: center; justify-content: center;
            font-size: 28px; color: white; font-weight: 700;
        }
        .avatar-edit-btn {
            position: absolute; bottom: 0; right: 0;
            width: 24px; height: 24px; border-radius: 50%;
            background: var(--primary); color: white;
            display: flex; align-items: center; justify-content: center;
            cursor: pointer; font-size: 11px; border: 2px solid white;
        }
        .toast {
            position: fixed; top: 20px; right: 20px;
            background: #2e7d32; color: white;
            padding: 12px 20px; border-radius: 8px;
            font-size: 14px; z-index: 9999;
            animation: fadeout 3s forwards;
        }
        @keyframes fadeout { 0%{opacity:1} 70%{opacity:1} 100%{opacity:0;display:none} }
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
    String avatarUpdated = request.getParameter("avatarUpdated");
%>

<c:if test="${param.avatarUpdated == 1}">
    <div class="toast"><i class="fas fa-check-circle"></i> Avatar updated!</div>
</c:if>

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

<div class="page-container">
    <a href="mainPage.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Home</a>

    <div style="display:flex;align-items:center;gap:20px;margin-bottom:32px;">
        <div class="avatar-wrap">
            <c:choose>
                <c:when test="${not empty result.avatar}">
                    <img class="avatar-img" src="${result.avatar}" alt="Avatar">
                </c:when>
                <c:otherwise>
                    <div class="avatar-letter">${fn:substring(result.consumerName, 0, 1)}</div>
                </c:otherwise>
            </c:choose>
            <label for="avatarInput" class="avatar-edit-btn" title="Change avatar">
                <i class="fas fa-camera"></i>
            </label>
        </div>
        <div>
            <div class="page-title">${result.consumerName}</div>
            <div class="page-subtitle">User ID: ${result.consumerId}</div>
        </div>
    </div>

    <form id="avatarForm" action="/foodRetrieval/ConsumerAvatarUploadServlet"
          method="post" enctype="multipart/form-data" style="display:none;">
        <input type="hidden" name="consumerId" value="${result.consumerId}">
        <input type="file" id="avatarInput" name="avatar" accept="image/*">
    </form>

    <div class="card" style="margin-bottom:20px;">
        <div class="info-row">
            <span class="info-label">Username</span>
            <span class="info-value">${result.consumerName}</span>
        </div>
        <div class="info-row">
            <span class="info-label">User ID</span>
            <span class="info-value">${result.consumerId}</span>
        </div>
        <div class="info-row">
            <span class="info-label">Age</span>
            <span class="info-value">${result.age}</span>
        </div>
        <div class="info-row">
            <span class="info-label">Gender</span>
            <span class="info-value">
                <c:choose>
                    <c:when test="${result.gender == 0}">Female</c:when>
                    <c:otherwise>Male</c:otherwise>
                </c:choose>
            </span>
        </div>
    </div>

    <div style="display:flex;gap:12px;flex-wrap:wrap;">
        <button class="btn btn-primary" onclick="window.location.href='/foodRetrieval/ConsumerUpdatePersonalMessageServlet?id=<%= consumerId %>'">
            <i class="fas fa-edit"></i> Edit Profile
        </button>
        <button class="btn btn-outline" onclick="window.location.href='mainPage.jsp'">
            <i class="fas fa-home"></i> Back to Home
        </button>
        <button class="btn btn-outline" onclick="window.location.href='loginMain.jsp'">
            <i class="fas fa-sign-out-alt"></i> Sign Out
        </button>
    </div>
</div>

<script>
document.getElementById('avatarInput').addEventListener('change', function() {
    if (this.files && this.files[0]) {
        document.getElementById('avatarForm').submit();
    }
});
</script>
<script src="js/global.js"></script>
</body>
</html>
