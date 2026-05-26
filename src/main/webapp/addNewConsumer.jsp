
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up — Food Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 100%;
            max-width: 500px;
            margin: 50px auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .container h3 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
        }
        .form-group input[type="text"],
        .form-group input[type="password"],
        .form-group input[type="radio"],
        .form-group input[type="checkbox"] {
            width: calc(100% - 22px);
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .form-group input[type="radio"],
        .form-group input[type="checkbox"] {
            width: auto;
        }
        .form-group .gender-label {
            display: inline-block;
            margin-right: 10px;
        }
        .form-group .grade-label {
            display: block;
            margin: 5px 0;
        }
        .form-group input[type="submit"] {
            width: 100%;
            padding: 10px;
            font-size: 16px;
            background-color: #0b0c0a;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .form-group input[type="submit"]:hover {
            background-color: #7e7d75;
        }
    </style>
</head>
<body>
<div class="container">
    <h3>Sign Up</h3>
    <form action="/foodRetrieval/addNewConsumerServlet" method="post">
        <div class="form-group">
            <label for="consumerName">Username</label>
            <input type="text" id="consumerName" name="consumerName" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="text" id="password" name="password" required>
        </div>
        <div class="form-group">
            <label for="age">Age</label>
            <input type="text" id="age" name="age" required>
        </div>
        <div class="form-group">
            <label>Gender</label>
            <label class="gender-label">
                <input type="radio" name="gender" value="0"> Female
            </label>
            <label class="gender-label">
                <input type="radio" name="gender" value="1"> Male
            </label>
        </div>
        <div class="form-group">
            <label>Membership Level</label>
            <label class="grade-label">
                <input type="checkbox" name="consumerGrade" value="1"> Level 1
            </label>
            <label class="grade-label">
                <input type="checkbox" name="consumerGrade" value="2"> Level 2
            </label>
            <label class="grade-label">
                <input type="checkbox" name="consumerGrade" value="3"> Level 3
            </label>
        </div>
        <div class="form-group">
            <input type="hidden" name="newOrNot" value="1">
            <input type="submit" value="Submit">
        </div>
    </form>
</div>
</body>
</html>