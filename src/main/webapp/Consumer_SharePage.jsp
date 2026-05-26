
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Share with Friend — Food Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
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
        .container {
            padding: 20px;
        }
        .friend-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .friend-table th, .friend-table td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }
        .friend-table th {
            background-color: #0b0c0a;
            color: white;
        }
        .friend-table tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .friend-table tr:hover {
            background-color: #ddd;
        }
        .image-item img {
            width: 320px;
            height: 240px;
            object-fit: cover;
        }
        .icons .icon {
            cursor: pointer;
            margin: 0 5px;
            font-size: 24px;
            color: #ff4b5c;
        }
        .icons .icon:hover {
            color: #e91e63;
        }
        .actions {
            margin-top: 20px;
            text-align: center;
        }
        .actions a {
            display: inline-block;
            margin: 0 10px;
            padding: 10px 20px;
            background-color: #0b0c0a;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
        .actions a:hover {
            background-color: #7e7d75;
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
            response.sendRedirect("loginMain.jsp"); return; // 如果用户未登录，重定向到登录页面
        }
    %>
    <h2>Select a friend to share with</h2>
</div>
<div class="container">
    <table class="friend-table">
        <thead>
        <tr>
            <th>Friend</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${result}" var="r">
            <tr>
                <td>${r.consumerName}</td>
                <td>
                    <a href="/foodRetrieval/addShareImageServlet?imageId=${imageToBeShared}&friendId1=${r.friendId1}&friendId2=${r.friendId2}">Share</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>