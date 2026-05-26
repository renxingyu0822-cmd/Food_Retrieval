
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Shared Images — Food Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #0b0c0a;
            color: white;
            padding: 20px;
            text-align: center;
            border-bottom: 5px solid #7e7d75;
            position: relative;
        }
        .header h1 {
            margin: 0;
            font-size: 36px;
        }
        .header h2 {
            margin: 10px 0 0;
            font-size: 24px;
            font-weight: 300;
        }
        .back-icon {
            position: absolute;
            top: 20px;
            left: 20px;
            font-size: 24px;
            color: white;
            cursor: pointer;
        }
        .back-icon a {
            color: inherit;
            text-decoration: none;
        }
        .back-icon a:hover {
            color: #e0e0e0;
        }
        .image-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            padding: 20px;
        }
        .image-item {
            position: relative;
            text-align: center;
            background-color: white;
            border: 1px solid #ccc;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .image-item img {
            width: 320px;
            height: 240px;
            object-fit: cover;
        }
        .icons {
            position: absolute;
            bottom: 10px;
            right: 10px;
        }
        .icons .icon {
            cursor: pointer;
            margin: 0 5px;
            font-size: 24px;
            color: #0b0c0a;
        }
        .icons .icon:hover {
            color: #7e7d75;
        }
    </style>
</head>
<body>
<div class="header">
    <div class="back-icon">
        <a href="mainPage.jsp"><i class="fas fa-arrow-left"></i></a>
    </div>
    <h1>Food Image Retrieval System</h1>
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
            response.sendRedirect("loginMain.jsp"); return; // 如果未登录，重定向到登录页面
        }
    %>
    <h2>Hello <%= consumerName %>, here are images shared by ${friendName}</h2>
</div>

<div class="image-grid">
    <c:forEach items="${result}" var="r">
        <div class="image-item">
            <img src="${r.imageData}" alt="Shared image">
        </div>
    </c:forEach>
</div>


</body>
</html>