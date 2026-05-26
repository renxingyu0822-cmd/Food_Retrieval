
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

        .search-bar input[type="text"] {
            width: 600px; /* 设置搜索框宽度 */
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
        .icons {
            margin-top: 5px;
        }
        .icons .icon {
            cursor: pointer;
            margin: 0 5px;
            font-size: 20px;
            text-decoration: none;
            color: inherit;
        }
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
        .image-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: left;
            padding: 20px;
        }
        .image-item {
            position: relative;
            text-align: center;
            margin-bottom: 20px;
        }
        .image-grid img {
            width: 320px;
            height: 240px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .icons {
            margin-top: 5px;
        }
        .icons .icon {
            cursor: pointer;
            margin: 0 5px;
            font-size: 20px;
            text-decoration: none;
            color: inherit;
        }
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
        }
        .modal-content {
            background-color: white;
            margin: 10% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
            max-width: 600px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .modal-header h2 {
            margin: 0;
        }
        .close-btn {
            color: #aaa;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
        }
        .close-btn:hover,
        .close-btn:focus {
            color: black;
        }
        .modal-body {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .modal-body label {
            font-weight: bold;
        }
        .modal-body p {
            margin: 0;
        }
        .modal-footer {
            text-align: right;
            border-top: 1px solid #ddd;
            padding-top: 10px;
            margin-top: 20px;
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

    <div class="image-grid">
        <c:forEach items="${result}" var="r">
            <div class="image-item" data-title="${r.fTag}" data-description="${r.imageData}" data-subtitle="${r.sTag}" data-image-id="${r.imageId}">
                <img src="${r.imageData}" width="320" height="240">
                <div class="icons">
                    <a class="icon info-btn"><i class="fas fa-info-circle"></i></a>
                    <a href="/foodRetrieval/deleteImageServlet?imageId=${r.imageId}" class="icon"><i class="fas fa-trash"></i></a>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Modal -->
    <div id="imageInfoModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>图片信息</h2>
                <span class="close-btn" onclick="closeModal()">&times;</span>
            </div>
            <div class="modal-body">
                <label for="imageTitle">一级分类</label>
                <p id="imageTitle"></p>
                <label for="imageSubtitle">二级分类</label>
                <p id="imageSubtitle"></p>
                <label for="imageDescription">图片形容</label>
                <p id="imageDescription"></p>
                <input type="hidden" id="imageId" name="imageId">
            </div>
            <div class="modal-footer">
                <button type="button" onclick="closeModal()">Close</button>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const infoButtons = document.querySelectorAll('.info-btn');
            infoButtons.forEach(button => {
                button.addEventListener('click', function () {
                    const imageItem = this.closest('.image-item');
                    const imageId = imageItem.dataset.imageId;
                    const title = imageItem.dataset.title;
                    const subtitle = imageItem.dataset.subtitle;
                    const description = imageItem.dataset.description;

                    document.getElementById('imageId').value = imageId;
                    document.getElementById('imageTitle').textContent = title;
                    document.getElementById('imageSubtitle').textContent = subtitle;
                    document.getElementById('imageDescription').textContent = description;

                    openModal();
                });
            });
        });

        function openModal() {
            document.getElementById('imageInfoModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('imageInfoModal').style.display = 'none';
        }
    </script>
</div>
</body>
</html>
