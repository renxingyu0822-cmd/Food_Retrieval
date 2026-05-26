
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Image Search System</title>
    <script src="https://cdn.jsdelivr.net/npm/echarts@5.4.2/dist/echarts.min.js"></script>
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
            background-color: #f1f1f1;
            padding: 20px;
            text-align: center;
            position: relative;
        }
        .header .user-icons {
            position: absolute;
            top: 20px;
            right: 20px;
            font-size: 32px;
        }
        .header .user-icons a {
            color: #333;
            text-decoration: none;
            margin-left: 15px;
        }
        .header .user-icons a:hover {
            color: #7e7d75;
        }

        .search-bar input[type="text"] {
            width: 600px;
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .search-bar button {
            padding: 10px 20px;
            font-size: 16px;
            background-color: #0b0c0a;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 10px;
        }
        .search-bar button:hover {
            background-color: #7e7d75;
        }
        .topnav {
            overflow: hidden;
            background-color: #333;
        }
        .topnav a {
            float: left;
            display: block;
            color: #f2f2f2;
            text-align: center;
            padding: 20px 25px;
            text-decoration: none;
        }
        .topnav a:hover {
            background-color: #ddd;
            color: black;
        }

        .image-grid img {
            width: 320px;
            height: 240px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .logout-button {
            position: absolute;
            top: 20px;
            right: 20px;
            background-color: #d9534f;
            color: #fff;
            padding: 10px 20px;
            font-size: 14px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
        }
        .logout-button:hover {
            background-color: #c9302c;
        }
        .icons .icon {
            cursor: pointer;
            margin: 0 5px;
            font-size: 20px;
            text-decoration: none;
            color: inherit;
        }

        .modal-header h2 {
            margin: 0;
        }

        .modal-body label {
            font-weight: bold;
        }
        .modal-body p {
            margin: 0;
        }

        .modal-footer button {
            padding: 10px 20px;
            font-size: 16px;
            background-color: #0b0c0a;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .modal-footer button:hover {
            background-color: #7e7d75;
        }
        .table-container {
            margin: 20px auto;
            width: 80%;
            max-width: 1000px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            border-spacing: 0;
            background-color: white;
        }
        th, td {
            padding: 12px 15px;
            text-align: left;
        }
        th {
            background-color: #0b0c0a;
            color: #fff;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #ddd;
        }
        .add-button {
            display: block;
            width: 150px;
            margin: 20px auto;
            padding: 10px 20px;
            font-size: 16px;
            background-color: #0b0c0a;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-align: center;
        }
        .add-button:hover {
            background-color: #7e7d75;
        }
    </style>
</head>

<body>
<div class="header">
    <h1>欢迎来到管理员界面</h1>
    <%
        String managerName = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("managerName".equals(cookie.getName())) {
                    managerName = cookie.getValue();
                }
            }
        }
        if (managerName == null) {
            response.sendRedirect("loginMain.jsp"); return; // 如果用户未登录，重定向到登录页面
        }
    %>
    <h2>欢迎，管理员<%= managerName %></h2>
    <a href="loginMain.jsp" class="logout-button">退出登录</a>

    <div class="topnav">
        <a href="/foodRetrieval/ManagerAllPicturesServlet">图片管理</a>
        <a href="/foodRetrieval/selectAllConsumerServlet">用户管理</a>
        <a href="/foodRetrieval/Manager_pieGraphServlet">图片统计图查询</a>
    </div>
</div>

<div class="table-container">
    <table>
        <thead>
        <tr>
            <th>用户ID</th>
            <th>用户名称</th>
            <th>性别</th>
            <th>年龄</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${consumers}" var="consumer">
            <tr>
                <td>${consumer.consumerId}</td>
                <td>${consumer.consumerName}</td>
                <td>
                    <c:if test="${consumer.gender == 0}">
                        女
                    </c:if>
                    <c:if test="${consumer.gender == 1}">
                        男
                    </c:if>
                </td>
                <td>${consumer.age}</td>
                <td>
                    <a href="/foodRetrieval/ConsumerIndicateMessageServlet?id=${consumer.consumerId}">修改</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<button class="add-button" id="add">新增</button>

<script>
    document.getElementById("add").onclick = function (ev) {
        location.href = "Manager_addConsumer.jsp";
    }
</script>

</body>
</html>