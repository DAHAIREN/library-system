<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新用户注册 - 系统终端</title>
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
            position: relative;
        }

        .scan-line {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, transparent, #a855f7, transparent);
            animation: scan 4s linear infinite;
            z-index: 1000;
            opacity: 0.3;
            pointer-events: none;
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
            background: transparent;
            z-index: 0;
            opacity: 0.15;
        }

        .grid-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                linear-gradient(rgba(0, 240, 255, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 240, 255, 0.03) 1px, transparent 1px),
                linear-gradient(rgba(0, 212, 255, 0.02) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 212, 255, 0.02) 1px, transparent 1px);
            background-size: 10px 10px, 10px 10px, 50px 50px, 50px 50px;
            z-index: 0;
        }

        .register-container {
            position: relative;
            z-index: 1;
            background: rgba(13, 17, 23, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid #30363d;
            border-radius: 12px;
            padding: 50px;
            width: 480px;
            box-shadow: 
                0 0 50px rgba(0, 212, 255, 0.15),
                0 0 100px rgba(0, 0, 0, 0.5),
                inset 0 0 80px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }

        .register-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(90deg, #a855f7, #00f0ff, #a855f7);
            animation: gradient-shift 3s ease infinite;
        }

        @keyframes gradient-shift {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }

        .register-container::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 1px;
            background: linear-gradient(90deg, transparent, #30363d, transparent);
        }

        .hud-corner {
            position: absolute;
            width: 30px;
            height: 30px;
        }

        .hud-corner.tl {
            top: 0;
            left: 0;
            border-top: 2px solid #a855f7;
            border-left: 2px solid #a855f7;
        }

        .hud-corner.tr {
            top: 0;
            right: 0;
            border-top: 2px solid #a855f7;
            border-right: 2px solid #a855f7;
        }

        .hud-corner.bl {
            bottom: 0;
            left: 0;
            border-bottom: 2px solid #a855f7;
            border-left: 2px solid #a855f7;
        }

        .hud-corner.br {
            bottom: 0;
            right: 0;
            border-bottom: 2px solid #a855f7;
            border-right: 2px solid #a855f7;
        }

        .terminal-header {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #21262d;
        }

        .terminal-dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            position: relative;
            transition: all 0.3s ease;
        }

        .terminal-dot::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            border-radius: 50%;
            opacity: 0.5;
        }

        .terminal-dot.red { 
            background: #f85149; 
            box-shadow: 0 0 10px rgba(248, 81, 73, 0.5);
        }
        .terminal-dot.yellow { 
            background: #d29922; 
            box-shadow: 0 0 10px rgba(210, 153, 34, 0.5);
        }
        .terminal-dot.green { 
            background: #3fb950; 
            box-shadow: 0 0 10px rgba(63, 185, 80, 0.5);
        }

        .terminal-title {
            color: #8b949e;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 3px;
            margin-left: 12px;
            font-weight: bold;
        }

        .system-title {
            font-size: 24px;
            font-weight: bold;
            color: #a855f7;
            text-align: center;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 5px;
            text-shadow: 0 0 30px rgba(0, 212, 255, 0.4);
        }

        .system-subtitle {
            font-size: 11px;
            color: #6e7681;
            text-align: center;
            margin-bottom: 35px;
            letter-spacing: 4px;
            text-transform: uppercase;
        }

        .form-group {
            margin-bottom: 20px;
            position: relative;
        }

        .form-group label {
            display: block;
            color: #00f0ff;
            margin-bottom: 8px;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-weight: bold;
        }

        .form-group label::before {
            content: '[ ';
            color: #a855f7;
        }

        .form-group label::after {
            content: ' ]';
            color: #a855f7;
        }

        .form-control {
            width: 100%;
            padding: 14px 16px;
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #e6edf3;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            transition: all 0.3s ease;
            outline: none;
            letter-spacing: 1px;
            position: relative;
        }

        .form-control:focus {
            border-color: #a855f7;
            box-shadow: 
                0 0 20px rgba(0, 212, 255, 0.3),
                inset 0 0 20px rgba(0, 212, 255, 0.05);
        }

        .form-control::placeholder {
            color: #484f58;
            letter-spacing: 2px;
        }

        .form-control:-webkit-autofill,
        .form-control:-webkit-autofill:hover,
        .form-control:-webkit-autofill:focus {
            -webkit-box-shadow: 0 0 0 30px #0d1117 inset;
            -webkit-text-fill-color: #e6edf3;
        }

        .btn-register {
            width: 100%;
            padding: 16px;
            background: rgba(0, 212, 255, 0.05);
            border: 2px solid #a855f7;
            color: #a855f7;
            font-family: 'Consolas', monospace;
            font-size: 13px;
            font-weight: bold;
            cursor: pointer;
            border-radius: 8px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 4px;
            margin-top: 20px;
            position: relative;
            overflow: hidden;
        }

        .btn-register::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0, 212, 255, 0.2), transparent);
            transition: left 0.5s ease;
        }

        .btn-register:hover::before {
            left: 100%;
        }

        .btn-register:hover {
            background: rgba(0, 212, 255, 0.15);
            box-shadow: 0 0 30px rgba(0, 212, 255, 0.5);
            text-shadow: 0 0 20px #a855f7;
            transform: translateY(-2px);
        }

        .alert-danger {
            background: rgba(248, 81, 73, 0.1);
            border-left: 3px solid #f85149;
            padding: 14px;
            color: #f85149;
            font-size: 12px;
            margin-bottom: 20px;
            border-radius: 0 6px 6px 0;
            letter-spacing: 1px;
            text-transform: uppercase;
            animation: shake 0.5s ease;
        }

        .alert-success {
            background: rgba(63, 185, 80, 0.1);
            border-left: 3px solid #3fb950;
            padding: 14px;
            color: #3fb950;
            font-size: 12px;
            margin-bottom: 20px;
            border-radius: 0 6px 6px 0;
            letter-spacing: 1px;
            text-transform: uppercase;
            animation: fade-in 0.5s ease;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        @keyframes fade-in {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .links {
            margin-top: 25px;
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #21262d;
        }

        .links a {
            color: #00f0ff;
            text-decoration: none;
            font-size: 12px;
            letter-spacing: 2px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            padding: 8px 20px;
            border-radius: 4px;
        }

        .links a:hover {
            color: #a855f7;
            background: rgba(0, 212, 255, 0.1);
        }

        .footer-text {
            text-align: center;
            margin-top: 25px;
            font-size: 10px;
            color: #6e7681;
            letter-spacing: 2px;
            line-height: 1.8;
            text-transform: uppercase;
        }

        .footer-text span {
            color: #00f0ff;
            font-weight: bold;
        }

        .progress-bar {
            height: 3px;
            background: #161b22;
            border-radius: 2px;
            margin-top: 8px;
            overflow: hidden;
            border: 1px solid #30363d;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #a855f7, #00f0ff);
            width: 0%;
            transition: width 0.3s ease, background 0.3s ease;
            border-radius: 1px;
        }

        .password-strength {
            font-size: 10px;
            color: #6e7681;
            margin-top: 6px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .input-glow {
            animation: input-pulse 2s infinite;
        }

        @keyframes input-pulse {
            0%, 100% { box-shadow: 0 0 5px rgba(0, 212, 255, 0.2); }
            50% { box-shadow: 0 0 15px rgba(0, 212, 255, 0.4); }
        }

        .security-info {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            margin-bottom: 20px;
            border-bottom: 1px solid #21262d;
            font-size: 9px;
            color: #6e7681;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .security-info span {
            color: #3fb950;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="scan-line"></div>
    <div class="grid-bg"></div>
    <div class="matrix-bg" id="matrixBg"></div>

    <div class="register-container">
        <div class="hud-corner tl"></div>
        <div class="hud-corner tr"></div>
        <div class="hud-corner bl"></div>
        <div class="hud-corner br"></div>

        <div class="terminal-header">
            <div class="terminal-dot red"></div>
            <div class="terminal-dot yellow"></div>
            <div class="terminal-dot green"></div>
            <span class="terminal-title">USER_REGISTRATION_TERMINAL</span>
        </div>

        <h1 class="system-title">NEW ACCOUNT SETUP</h1>
        <p class="system-subtitle">INITIALIZE_USER_PROFILE_PROTOCOL</p>

        <div class="security-info">
            <span>SECURITY: <span>HIGH</span></span>
            <span>ENCRYPTION: <span>AES-256</span></span>
            <span>PROTOCOL: <span>HTTPS</span></span>
        </div>

        <c:if test="${not empty error}">
            <div class="alert-danger">
                [!] ERROR: ${error}
            </div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert-success">
                [+] SUCCESS: ${success}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/register" method="post" id="registerForm" onsubmit="return validateForm()">
            <input type="hidden" name="csrf_token" value="${sessionScope.csrf_token}">

            <div class="form-group">
                <label>用户名</label>
                <input type="text" name="username" id="username" class="form-control" required placeholder="输入用户名">
            </div>

            <div class="form-group">
                <label>密码</label>
                <input type="password" name="password" id="password" class="form-control" required placeholder="输入密码">
                <div class="progress-bar">
                    <div class="progress-fill" id="passwordProgress"></div>
                </div>
                <div class="password-strength" id="passwordStrength">强度: 无</div>
            </div>

            <div class="form-group">
                <label>确认密码</label>
                <input type="password" name="confirmPassword" id="confirmPassword" class="form-control" required placeholder="确认密码">
            </div>

            <div class="form-group">
                <label>邮箱</label>
                <input type="email" name="email" id="email" class="form-control" placeholder="邮箱(可选)">
            </div>

            <button type="submit" class="btn-register">
                创建账户
            </button>
        </form>

        <div class="links">
            <a href="${pageContext.request.contextPath}/login.jsp">RETURN_TO_LOGIN</a>
        </div>

        <div class="footer-text">
            <p>SYSTEM_VERSION: 2.0.0</p>
            <p>SESSION_ID: <span>ENCRYPTED</span></p>
        </div>
    </div>

    <script>
        document.getElementById('password').addEventListener('input', function(e) {
            const password = e.target.value;
            const progress = document.getElementById('passwordProgress');
            const strength = document.getElementById('passwordStrength');
            
            let level = 0;
            let text = 'STRENGTH: NONE';
            let color = '#6e7681';

            if (password.length >= 6) level++;
            if (password.length >= 8) level++;
            if (password.length >= 12) level++;
            if (/[a-z]/.test(password) && /[A-Z]/.test(password)) level++;
            if (/[0-9]/.test(password)) level++;
            if (/[^a-zA-Z0-9]/.test(password)) level++;

            switch (level) {
                case 1: 
                case 2: text = 'STRENGTH: WEAK'; color = '#f85149'; break;
                case 3: text = 'STRENGTH: LOW'; color = '#d29922'; break;
                case 4: text = 'STRENGTH: MEDIUM'; color = '#58a6ff'; break;
                case 5: text = 'STRENGTH: STRONG'; color = '#a855f7'; break;
                case 6: text = 'STRENGTH: MAXIMUM'; color = '#00f0ff'; break;
            }

            progress.style.width = (level * 16.67) + '%';
            progress.style.background = color;
            strength.textContent = text;
            strength.style.color = color;
        });

        function validateForm() {
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (!username.trim()) {
                return false;
            }
            if (password.length < 6) {
                return false;
            }
            if (password !== confirmPassword) {
                return false;
            }
            return true;
        }

        function createMatrixRain() {
            const canvas = document.createElement('canvas');
            canvas.width = window.innerWidth;
            canvas.height = window.innerHeight;
            canvas.style.position = 'fixed';
            canvas.style.top = '0';
            canvas.style.left = '0';
            canvas.style.pointerEvents = 'none';
            canvas.style.zIndex = '0';
            document.body.appendChild(canvas);

            const ctx = canvas.getContext('2d');
            const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789@#$%^&*(){}[]<>';
            const fontSize = 14;
            const columns = canvas.width / fontSize;
            const drops = Array(Math.floor(columns)).fill(1);

            function draw() {
                ctx.fillStyle = 'rgba(10, 10, 15, 0.05)';
                ctx.fillRect(0, 0, canvas.width, canvas.height);

                ctx.fillStyle = '#00f0ff';
                ctx.font = fontSize + 'px Consolas';

                for (let i = 0; i < drops.length; i++) {
                    const text = chars[Math.floor(Math.random() * chars.length)];
                    ctx.fillText(text, i * fontSize, drops[i] * fontSize);

                    if (drops[i] * fontSize > canvas.height && Math.random() > 0.975) {
                        drops[i] = 0;
                    }
                    drops[i]++;
                }
            }

            setInterval(draw, 50);
        }

        createMatrixRain();
    </script>
</body>
</html>