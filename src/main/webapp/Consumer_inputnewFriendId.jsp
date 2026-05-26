
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Friend — Food Retrieval System</title>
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
        .search-bar {
            margin: 20px 0;
            text-align: center;
        }
        .search-bar input[type="text"] {
            width: 300px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }
        .search-bar button {
            padding: 10px 20px;
            background-color: #0b0c0a;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .search-bar button:hover {
            background-color: #7e7d75;
        }
    </style>
</head>
<body>
<div class="header">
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
    <h2>Welcome, <%= consumerName %></h2>
    <div class="back-icon">
        <a href="previousPage.jsp"><i class="fas fa-arrow-left"></i></a>
    </div>
</div>

<div class="container">
    <div class="search-bar">
        <form action="/foodRetrieval/searchAddConsumerServlet" method="get">
            <input type="text" name="consumerId" placeholder="Enter user ID to add as friend">
            <button type="submit">Search</button>
        </form>
    </div>

    <table class="friend-table">
        <thead>
        <tr>
            <th>Username</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>

            <tr>
                <td>${result.consumerName}</td>
                <td>
                    <a href="/foodRetrieval/addFriendServlet?friendId1=${result.consumerId}&friendId2=<%= consumerId %>">Add Friend</a>
                </td>
            </tr>

        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</body>
</html>