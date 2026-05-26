
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile — Food Retrieval System</title>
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
            width: 100%;
            max-width: 600px;
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h3 {
            text-align: center;
            color: #333;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: bold;
        }
        .form-group input[type="text"],
        .form-group input[type="password"],
        .form-group input[type="number"] {
            width: calc(100% - 20px);
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            margin-bottom: 10px;
        }
        .form-group input[type="radio"],
        .form-group input[type="checkbox"] {
            margin-right: 5px;
        }
        .buttons {
            text-align: center;
        }
        .buttons input[type="submit"], .buttons button {
            padding: 10px 20px;
            font-size: 16px;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }
        .buttons input[type="submit"] {
            background-color: #131119;
        }
        .buttons input[type="submit"]:hover {
            background-color: #7e7d75;
        }
        .buttons button {
            background-color: #131119;
        }
        .buttons button:hover {
            background-color: #7e7d75;
        }
    </style>
</head>
<body>
<div class="container">
    <h3>Edit Profile</h3>
    <form action="/foodRetrieval/consumerupdateServlet" method="post">
        <input type="hidden" name="consumerId" value="${result.consumerId}">

        <div class="form-group">
            <label for="consumerName">Username</label>
            <input type="text" id="consumerName" name="consumerName" value="${result.consumerName}" required>
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" value="${result.password}" required>
        </div>

        <div class="form-group">
            <label for="age">Age</label>
            <input type="number" id="age" name="age" value="${result.age}" required>
        </div>

        <div class="form-group">
            <label>Gender</label>
            <label><input type="radio" name="gender" value="0" <c:if test="${result.gender == 0}">checked="checked"</c:if>>Female</label>
            <label><input type="radio" name="gender" value="1" <c:if test="${result.gender == 1}">checked="checked"</c:if>>Male</label>
        </div>

        <input type="hidden" name="consumerGrade" value="${result.consumerGrade}">
        <input type="hidden" name="money" value="${result.money}">

        <div class="buttons">
            <input type="submit" value="Save">
            <button type="button" onclick="window.location.href='mainPage.jsp'">Cancel</button>
        </div>
    </form>
</div>
</body>
</html>