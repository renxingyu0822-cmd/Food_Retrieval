
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>修改用户信息</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #fff;
            padding: 20px 40px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 500px;
            text-align: center;
        }
        .container h3 {
            margin-bottom: 20px;
            color: #333;
        }
        .form-group {
            margin-bottom: 15px;
            text-align: left;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
        }
        .form-group input[type="text"],
        .form-group input[type="password"],
        .form-group input[type="radio"] {
            width: calc(100% - 20px);
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            margin-bottom: 10px;
        }
        .form-group input[type="radio"] {
            width: auto;
            margin-right: 5px;
        }
        .form-group .radio-group {
            display: flex;
            align-items: center;
        }
        .form-group .radio-group label {
            margin-right: 10px;
            color: #333;
        }
        .form-group .radio-group input {
            margin-right: 5px;
        }
        .form-actions {
            text-align: center;
        }
        .form-actions input[type="submit"] {
            background-color: #0b0c0a;
            color: #fff;
            padding: 10px 20px;
            font-size: 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .form-actions input[type="submit"]:hover {
            background-color: #7e7d75;
        }
    </style>
</head>
<body>
<div class="container">
    <h3>修改用户信息</h3>
    <form action="/foodRetrieval/Manager_consumerupdateServlet" method="post">
        <input type="hidden" name="consumerId" value="${result.consumerId}">
        <div class="form-group">
            <label for="consumerName">用户名：</label>
            <input type="text" id="consumerName" name="consumerName" value="${result.consumerName}" required>
        </div>
        <div class="form-group">
            <label for="password">密码：</label>
            <input type="password" id="password" name="password" value="${result.password}" required>
        </div>
        <div class="form-group">
            <label for="age">年龄：</label>
            <input type="text" id="age" name="age" value="${result.age}" required>
        </div>
        <div class="form-group">
            <label>性别：</label>
            <div class="radio-group">
                <c:if test="${result.gender == 0}">
                    <input type="radio" id="female" name="gender" value="0" checked="checked">
                    <label for="female">女</label>
                    <input type="radio" id="male" name="gender" value="1">
                    <label for="male">男</label>
                </c:if>
                <c:if test="${result.gender == 1}">
                    <input type="radio" id="female" name="gender" value="0">
                    <label for="female">女</label>
                    <input type="radio" id="male" name="gender" value="1" checked="checked">
                    <label for="male">男</label>
                </c:if>
            </div>
        </div>
        <input type="hidden" name="consumerGrade" value="${result.consumerGrade}">
        <input type="hidden" name="money" value="${result.money}">
        <div class="form-actions">
            <input type="submit" value="提交">
        </div>
    </form>
</div>
</body>
</html>
