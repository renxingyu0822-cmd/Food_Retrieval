<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In — Food Image Retrieval System</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #1E1E2E 0%, #2D2D42 50%, #3a3a5c 100%);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-wrapper {
            width: 100%;
            max-width: 440px;
            padding: 24px;
        }

        .login-logo {
            text-align: center;
            margin-bottom: 32px;
            color: white;
        }

        .login-logo .icon-circle {
            width: 64px;
            height: 64px;
            background: var(--primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin: 0 auto 16px;
        }

        .login-logo h1 {
            font-size: 20px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .login-logo p {
            font-size: 13px;
            color: rgba(255,255,255,0.5);
            margin-top: 6px;
        }

        .login-card {
            background: white;
            border-radius: 16px;
            padding: 36px 32px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }

        .tab-group { margin-bottom: 28px; }

        .form-section { display: none; }
        .form-section.active { display: block; }

        .form-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
        }

        .register-link {
            font-size: 13px;
            color: var(--text-light);
            text-decoration: none;
            transition: color 0.2s;
        }

        .register-link:hover { color: var(--primary); }

        .btn-login {
            width: 100%;
            padding: 13px;
            font-size: 15px;
            font-family: inherit;
            font-weight: 600;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: var(--radius-sm);
            cursor: pointer;
            transition: background 0.2s, transform 0.15s;
            margin-top: 8px;
        }

        .btn-login:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
        }

        .divider {
            text-align: center;
            color: var(--text-light);
            font-size: 13px;
            margin: 20px 0 16px;
            position: relative;
        }

        .divider::before, .divider::after {
            content: '';
            position: absolute;
            top: 50%;
            width: 42%;
            height: 1px;
            background: var(--border);
        }

        .divider::before { left: 0; }
        .divider::after { right: 0; }
    </style>
</head>
<body>

<div class="login-wrapper">
    <div class="login-logo">
        <div class="icon-circle">🍜</div>
        <h1>Food Image Retrieval System</h1>
        <p>Cross-modal Food Image Semantic Retrieval</p>
    </div>

    <div class="login-card">
        <div class="tab-group">
            <button class="tab-btn active" id="tab-user" onclick="switchTab('user')">User Login</button>
            <button class="tab-btn" id="tab-admin" onclick="switchTab('admin')">Admin Login</button>
        </div>

        <!-- User Login -->
        <div id="form-user" class="form-section active">
            <form action="/foodRetrieval/consumerLoginServlet" method="post">
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="consumerName" class="form-control" placeholder="请输入Username" required>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" placeholder="请输入Password" required>
                </div>
                <button type="submit" class="btn-login">Sign In</button>
            </form>
            <div class="divider">or</div>
            <a href="addNewConsumer.jsp" class="btn btn-outline" style="width:100%;justify-content:center;">
                Create account
            </a>
        </div>

        <!-- Admin Login -->
        <div id="form-admin" class="form-section">
            <form action="/foodRetrieval/managerLoginServlet" method="post">
                <div class="form-group">
                    <label>Admin account</label>
                    <input type="text" name="managerName" class="form-control" placeholder="请输入Admin account" required>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="managerPassword" class="form-control" placeholder="请输入Password" required>
                </div>
                <button type="submit" class="btn-login">Sign In</button>
            </form>
        </div>
    </div>
</div>

<script>
    function switchTab(type) {
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        document.querySelectorAll('.form-section').forEach(f => f.classList.remove('active'));
        document.getElementById('tab-' + type).classList.add('active');
        document.getElementById('form-' + type).classList.add('active');
    }
</script>
</body>
</html>
