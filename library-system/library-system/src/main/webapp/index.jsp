<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>LIBRARY SYSTEM - MAIN TERMINAL</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            min-height: 100vh;
            font-family: 'Consolas', 'Monaco', monospace;
        }

        .navbar {
            background: #0d1117;
            padding: 15px 30px;
            border-bottom: 1px solid #30363d;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.5);
        }

        .navbar-brand {
            font-size: 20px;
            font-weight: bold;
            color: #00f0ff !important;
            text-decoration: none;
            text-transform: uppercase;
            letter-spacing: 3px;
        }

        .navbar-brand::before {
            content: '> ';
            color: #a855f7;
        }

        .nav-links {
            display: flex;
            gap: 10px;
            list-style: none;
        }

        .nav-links a {
            color: #8b949e;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 4px;
            transition: all 0.3s ease;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .nav-links a:hover {
            background: rgba(0, 240, 255, 0.1);
            color: #00f0ff;
        }

        .nav-links a.active {
            background: rgba(0, 240, 255, 0.15);
            color: #00f0ff;
            border: 1px solid rgba(0, 240, 255, 0.3);
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px 20px;
            position: relative;
            z-index: 1;
        }

        .hero-section {
            text-align: center;
            padding: 60px 20px;
            margin-bottom: 40px;
        }

        .hero-title {
            font-size: 48px;
            font-weight: bold;
            color: #00f0ff;
            text-transform: uppercase;
            letter-spacing: 6px;
            margin-bottom: 15px;
            text-shadow: 0 0 30px rgba(0, 240, 255, 0.3);
        }

        .hero-subtitle {
            font-size: 14px;
            color: #8b949e;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 30px;
        }

        .search-container {
            max-width: 600px;
            margin: 0 auto;
        }

        .search-bar {
            display: flex;
            gap: 10px;
        }

        .search-bar input {
            flex: 1;
            padding: 14px 20px;
            background: #1c2128;
            border: 1px solid #30363d;
            border-radius: 4px;
            color: #e6edf3;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            outline: none;
            transition: all 0.3s ease;
            letter-spacing: 1px;
        }

        .search-bar input:focus {
            border-color: #a855f7;
            box-shadow: 0 0 20px rgba(0, 212, 255, 0.3);
        }

        .search-bar input::placeholder {
            color: #6e7681;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 24px;
            text-align: center;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #00f0ff;
        }

        .stat-card:hover {
            border-color: #00f0ff;
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0, 240, 255, 0.1);
        }

        .stat-card .icon {
            font-size: 28px;
            margin-bottom: 10px;
            color: #a855f7;
        }

        .stat-card .value {
            font-size: 32px;
            font-weight: bold;
            color: #00f0ff;
            margin-bottom: 6px;
        }

        .stat-card .label {
            font-size: 11px;
            color: #8b949e;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .quick-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .link-card {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 24px;
            text-decoration: none;
            color: #8b949e;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .link-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, #a855f7, #00f0ff);
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .link-card:hover {
            border-color: #a855f7;
            color: #a855f7;
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 212, 255, 0.1);
        }

        .link-card:hover::before {
            opacity: 1;
        }

        .link-card h3 {
            font-size: 16px;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: #00f0ff;
        }

        .link-card p {
            font-size: 12px;
            color: #6e7681;
        }

        .welcome-panel {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 24px;
            margin-bottom: 30px;
        }

        .welcome-panel h2 {
            color: #a855f7;
            font-size: 18px;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .welcome-panel p {
            color: #8b949e;
            font-size: 14px;
            line-height: 1.6;
        }

        .system-status {
            display: flex;
            gap: 15px;
            margin-top: 15px;
            flex-wrap: wrap;
        }

        .status-item {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 8px 15px;
            background: rgba(0, 240, 255, 0.05);
            border: 1px solid rgba(0, 240, 255, 0.2);
            border-radius: 20px;
            font-size: 11px;
            color: #00f0ff;
        }

        .status-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #00f0ff;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        .footer {
            text-align: center;
            padding: 30px;
            color: #6e7681;
            font-size: 11px;
            letter-spacing: 1px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">图书馆管理系统</a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/" class="active">首页</a></li>
            <li><a href="${pageContext.request.contextPath}/book/list?page=1">图书</a></li>
            <c:if test="${sessionScope.user != null}">
                <li><a href="${pageContext.request.contextPath}/borrow/my">我的借阅</a></li>
                <li><a href="${pageContext.request.contextPath}/profile.jsp">个人中心</a></li>
                <c:if test="${sessionScope.user.role == 1}">
                    <li><a href="${pageContext.request.contextPath}/book/admin/dashboard">管理</a></li>
                </c:if>
                <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
            </c:if>
            <c:if test="${sessionScope.user == null}">
                <li><a href="${pageContext.request.contextPath}/login.jsp">登录</a></li>
                <li><a href="${pageContext.request.contextPath}/register.jsp">注册</a></li>
            </c:if>
        </ul>
    </nav>

    <div class="container">
        <div class="hero-section">
            <h1 class="hero-title">图书馆管理终端</h1>
            <p class="hero-subtitle">知识数据库访问系统</p>
            
            <div class="search-container">
                <form action="${pageContext.request.contextPath}/book/search" method="get" class="search-bar">
                    <input type="text" name="keyword" placeholder="输入书名或作者搜索图书">
                    <button type="submit" class="btn btn-primary">搜索</button>
                </form>
            </div>
        </div>

        <div class="welcome-panel">
            <h2>系统状态</h2>
            <p>欢迎来到图书馆访问终端。通过数据库浏览找到并借阅图书。
               所有交易都会被记录并加密以确保安全。</p>
            <div class="system-status">
                <div class="status-item">
                    <span class="status-dot"></span>
                    系统在线
                </div>
                <div class="status-item">
                    <span class="status-dot"></span>
                    加密已激活
                </div>
                <div class="status-item">
                    <span class="status-dot"></span>
                    数据库已连接
                </div>
            </div>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="icon">📚</div>
                <div class="value">${bookCount}</div>
                <div class="label">图书总数</div>
            </div>
            <div class="stat-card">
                <div class="icon">👥</div>
                <div class="value">${userCount}</div>
                <div class="label">活跃用户</div>
            </div>
            <div class="stat-card">
                <div class="icon">📋</div>
                <div class="value">${borrowCount}</div>
                <div class="label">当前借阅</div>
            </div>
            <div class="stat-card">
                <div class="icon">✅</div>
                <div class="value">${returnCount}</div>
                <div class="label">已完成</div>
            </div>
        </div>

        <div class="quick-links">
            <a href="${pageContext.request.contextPath}/book/list?page=1" class="link-card">
                <h3>浏览图书</h3>
                <p>浏览完整的图书目录</p>
            </a>
            <a href="${pageContext.request.contextPath}/borrow/my" class="link-card">
                <h3>我的账户</h3>
                <p>管理您的借阅项目</p>
            </a>
            <a href="${pageContext.request.contextPath}/book/list?page=1" class="link-card">
                <h3>新书上架</h3>
                <p>图书馆最新添加的图书</p>
            </a>
            <a href="${pageContext.request.contextPath}/book/admin/dashboard" class="link-card">
                <h3>管理面板</h3>
                <p>系统管理界面</p>
            </a>
        </div>
    </div>

    <div class="footer">
        图书馆管理系统 v2.0 | 安全连接 | 保留所有权利
    </div>
</body>
</html>
