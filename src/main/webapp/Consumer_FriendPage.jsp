<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Friends — Food Retrieval System</title>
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

<div class="page-container">
    <a href="mainPage.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Home</a>
    <div class="page-title">My Friends</div>
    <div class="page-subtitle">管理你的Friends</div>

    <c:forEach items="${result}" var="r">
        <div class="friend-card">
            <div class="friend-avatar">${fn:substring(r.consumerName, 0, 1)}</div>
            <div class="friend-info">
                <div class="friend-name">${r.consumerName}</div>
                <div class="friend-id">ID: ${r.friendId1}</div>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
                <a href="/foodRetrieval/ChatServlet?friendId=${r.friendId1}"
                   class="btn btn-primary" style="font-size:13px;padding:7px 14px;">
                    <i class="fas fa-comment"></i> Chat
                </a>
                <a href="/foodRetrieval/friendShareImageServlet?friendId1=${r.friendId1}&friendId2=<%= consumerId %>&friendName=${r.consumerName}"
                   class="btn btn-outline" style="font-size:13px;padding:7px 14px;">
                    <i class="fas fa-images"></i> Shared Images
                </a>
                <a href="/foodRetrieval/consumerRemoveFriendServlet?relationshipId=${r.relationshipId}&friendId1=${r.friendId1}&friendId2=<%= consumerId %>"
                   class="btn btn-outline" style="font-size:13px;padding:7px 14px;color:#e53935;"
                   onclick="return confirm('Remove this friend?')">
                    <i class="fas fa-user-minus"></i> Remove
                </a>
            </div>
        </div>
    </c:forEach>

    <c:if test="${empty result}">
        <div class="empty-state">
            <i class="fas fa-user-friends"></i>
            <p>No friends yet</p>
        </div>
    </c:if>

    <div style="margin-top:24px;">
        <a href="Consumer_inputnewFriendId.jsp" class="btn btn-primary">
            <i class="fas fa-user-plus"></i> Add Friend
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.js"></script>
<script src="js/global.js"></script>
</body>
</html>
