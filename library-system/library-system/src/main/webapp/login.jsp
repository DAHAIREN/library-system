<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>系统登录 - 图书馆终端</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            font-family: 'Consolas', 'Monaco', monospace;
            overflow: hidden;
        }

        .scan-line {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, transparent, #00f0ff, transparent);
            animation: scan 3s linear infinite;
            z-index: 1000;
            opacity: 0.5;
        }

        @keyframes scan {
            0% { transform: translateY(-100%); }
            100% { transform: translateY(100vh); }
        }

        .matrix-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: 0;
        }

        .matrix-bg span {
            display: inline-block;
            color: rgba(0, 240, 255, 0.1);
            font-size: 12px;
            animation: matrix-fall 8s linear infinite;
            position: absolute;
        }

        @keyframes matrix-fall {
            0% { transform: translateY(-100%); opacity: 1; }
            100% { transform: translateY(100vh); opacity: 0; }
        }

        .login-container {
            position: relative;
            z-index: 1;
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 40px;
            width: 420px;
            box-shadow: 
                0 0 30px rgba(0, 240, 255, 0.1),
                inset 0 0 60px rgba(0, 0, 0, 0.5);
        }

        .login-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, transparent, #00f0ff, transparent);
            border-radius: 8px 8px 0 0;
        }

        .terminal-header {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
            padding-bottom: 12px;
            border-bottom: 1px solid #30363d;
        }

        .terminal-dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
        }

        .terminal-dot.red { background: #f85149; }
        .terminal-dot.yellow { background: #d29922; }
        .terminal-dot.green { background: #3fb950; }

        .terminal-title {
            color: #8b949e;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-left: 10px;
        }

        .system-title {
            font-size: 24px;
            font-weight: bold;
            color: #00f0ff;
            text-align: center;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 4px;
        }

        .system-subtitle {
            font-size: 12px;
            color: #8b949e;
            text-align: center;
            margin-bottom: 30px;
            letter-spacing: 2px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            color: #a855f7;
            margin-bottom: 8px;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .form-group label::before {
            content: '[ ';
            color: #00f0ff;
        }

        .form-group label::after {
            content: ' ]';
            color: #00f0ff;
        }

        .form-control {
            width: 100%;
            padding: 14px 16px;
            background: #1c2128;
            border: 1px solid #30363d;
            border-radius: 4px;
            color: #e6edf3;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            transition: all 0.3s ease;
            outline: none;
            letter-spacing: 1px;
        }

        .form-control:focus {
            border-color: #00f0ff;
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
        }

        .form-control::placeholder {
            color: #6e7681;
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: transparent;
            border: 1px solid #00f0ff;
            color: #00f0ff;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            border-radius: 4px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 3px;
            margin-top: 10px;
        }

        .btn-login:hover {
            background: rgba(0, 240, 255, 0.1);
            box-shadow: 0 0 25px rgba(0, 240, 255, 0.4);
            text-shadow: 0 0 15px #00f0ff;
        }

        .alert-danger {
            background: rgba(248, 81, 73, 0.1);
            border-left: 3px solid #f85149;
            padding: 12px;
            color: #f85149;
            font-size: 12px;
            margin-bottom: 15px;
            border-radius: 0 4px 4px 0;
        }

        .links {
            margin-top: 20px;
            text-align: center;
        }

        .links a {
            color: #a855f7;
            text-decoration: none;
            font-size: 12px;
            letter-spacing: 1px;
            transition: color 0.3s;
        }

        .links a:hover {
            color: #00f0ff;
        }

        .cursor-blink {
            display: inline-block;
            width: 8px;
            height: 16px;
            background: #00f0ff;
            animation: blink 1s infinite;
            margin-left: 2px;
            vertical-align: middle;
        }

        @keyframes blink {
            0%, 50% { opacity: 1; }
            51%, 100% { opacity: 0; }
        }

        .footer-text {
            text-align: center;
            margin-top: 20px;
            font-size: 10px;
            color: #6e7681;
            letter-spacing: 1px;
        }
    </style>
</head>
<body>
    <div class="scan-line"></div>
    <div class="matrix-bg" id="matrixBg"></div>

    <div class="login-container">
        <div class="terminal-header">
            <div class="terminal-dot red"></div>
            <div class="terminal-dot yellow"></div>
            <div class="terminal-dot green"></div>
            <span class="terminal-title">安全终端 v2.0</span>
        </div>

        <h1 class="system-title">登录系统</h1>
        <p class="system-subtitle">图书馆数据库终端</p>

        <c:if test="${not empty error}">
            <div class="alert-danger">
                <span style="color: #f85149;">[!] 错误:</span> ${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/login" method="post" id="loginForm" onsubmit="return validateForm()">
            <input type="hidden" name="csrf_token" value="${sessionScope.csrf_token}">

            <div class="form-group">
                <label>用户名</label>
                <input type="text" name="username" id="username" class="form-control" required placeholder="输入用户名">
            </div>

            <div class="form-group">
                <label>密码</label>
                <input type="password" name="password" id="password" class="form-control" required placeholder="输入密码">
            </div>

            <button type="submit" class="btn-login">
                登录系统<span class="cursor-blink"></span>
            </button>
        </form>

        <div class="links">
            <a href="${pageContext.request.contextPath}/register.jsp">新用户注册</a>
        </div>

        <div class="footer-text">
            系统状态: 在线 | 加密: AES-256 | 协议: 安全
        </div>
    </div>

    <script>
        function generateMatrix() {
            const container = document.getElementById('matrixBg');
            const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789@#$%^&*()';
            
            for (let i = 0; i < 50; i++) {
                const span = document.createElement('span');
                span.textContent = chars[Math.floor(Math.random() * chars.length)];
                span.style.left = Math.random() * 100 + '%';
                span.style.top = Math.random() * -100 + '%';
                span.style.animationDuration = (5 + Math.random() * 10) + 's';
                span.style.animationDelay = Math.random() * 5 + 's';
                container.appendChild(span);
            }
        }

        generateMatrix();

        function validateForm() {
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;

            if (!username.trim()) {
                return false;
            }
            if (!password.trim()) {
                return false;
            }
            return true;
        }
    </script>
</body>
</html>
