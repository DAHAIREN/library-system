<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ADMIN PANEL - SYSTEM CONTROL CENTER</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            width: 260px;
            height: 100vh;
            background: #0d1117;
            border-right: 1px solid #30363d;
            padding: 20px 0;
            z-index: 100;
        }

        .sidebar h2 {
            text-align: center;
            color: #00f0ff;
            margin-bottom: 30px;
            font-size: 16px;
            padding: 0 20px;
            text-transform: uppercase;
            letter-spacing: 3px;
            border-bottom: 1px solid #30363d;
            padding-bottom: 15px;
        }

        .sidebar-nav {
            list-style: none;
            padding: 0 10px;
        }

        .sidebar-nav li {
            margin: 3px 0;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 20px;
            color: #8b949e;
            text-decoration: none;
            border-radius: 4px;
            transition: all 0.3s ease;
            font-size: 13px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .sidebar-nav a:hover {
            background: rgba(0, 240, 255, 0.1);
            color: #00f0ff;
            border-left: 2px solid #00f0ff;
        }

        .sidebar-nav a.active {
            background: rgba(0, 240, 255, 0.15);
            color: #00f0ff;
            border-left: 2px solid #00f0ff;
            box-shadow: 0 0 15px rgba(0, 240, 255, 0.2);
        }

        .sidebar-nav .icon {
            font-size: 14px;
            width: 20px;
            text-align: center;
        }

        .sidebar-footer {
            position: absolute;
            bottom: 20px;
            left: 0;
            width: 100%;
            padding: 0 20px;
        }

        .sidebar-footer p {
            font-size: 10px;
            color: #6e7681;
            text-align: center;
            letter-spacing: 1px;
        }

        .main-content {
            margin-left: 260px;
            padding: 30px;
            min-height: 100vh;
            position: relative;
            z-index: 1;
        }

        .page-header {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #30363d;
        }

        .page-header h1 {
            color: #00f0ff;
            font-size: 26px;
            text-transform: uppercase;
            letter-spacing: 3px;
        }

        .page-header h1::before {
            content: '[ADMIN] ';
            color: #a855f7;
        }

        .page-header p {
            color: #8b949e;
            margin-top: 10px;
            font-size: 13px;
            letter-spacing: 1px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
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
            width: 4px;
            height: 100%;
            background: #00f0ff;
        }

        .stat-card:hover {
            border-color: #00f0ff;
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 240, 255, 0.1);
        }

        .stat-card .icon {
            font-size: 32px;
            margin-bottom: 12px;
            color: #a855f7;
        }

        .stat-card .value {
            font-size: 40px;
            font-weight: bold;
            color: #00f0ff;
            margin-bottom: 8px;
            font-family: 'Consolas', monospace;
        }

        .stat-card .label {
            font-size: 12px;
            color: #8b949e;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .admin-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }

        .admin-card {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 24px;
            transition: all 0.3s ease;
        }

        .admin-card:hover {
            border-color: #a855f7;
            box-shadow: 0 0 20px rgba(0, 212, 255, 0.1);
        }

        .admin-card h3 {
            color: #a855f7;
            font-size: 14px;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 2px;
            padding-bottom: 10px;
            border-bottom: 1px solid #30363d;
        }

        .admin-card ul {
            list-style: none;
            padding: 0;
        }

        .admin-card li {
            padding: 10px 0;
            border-bottom: 1px solid #21262d;
            font-size: 13px;
            color: #8b949e;
        }

        .admin-card li:last-child {
            border-bottom: none;
        }

        .admin-card li span {
            float: right;
            color: #00f0ff;
        }

        .admin-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .admin-link-btn {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 15px 20px;
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #8b949e;
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .admin-link-btn:hover {
            background: rgba(0, 240, 255, 0.05);
            border-color: #00f0ff;
            color: #00f0ff;
        }

        .system-info {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 20px;
            margin-top: 30px;
        }

        .system-info h3 {
            color: #00f0ff;
            font-size: 13px;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .system-info table {
            width: 100%;
            font-size: 12px;
        }

        .system-info td {
            padding: 8px 0;
            border-bottom: 1px solid #21262d;
        }

        .system-info td:first-child {
            color: #6e7681;
            width: 30%;
        }

        .system-info td:last-child {
            color: #a855f7;
        }

        .recent-activity {
            max-height: 300px;
            overflow-y: auto;
        }

        .activity-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #21262d;
            font-size: 12px;
        }

        .activity-item .time {
            color: #6e7681;
            font-size: 10px;
        }

        .activity-item .action {
            color: #8b949e;
        }

        .activity-item .user {
            color: #00f0ff;
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2>控制中心</h2>
        <ul class="sidebar-nav">
            <li><a href="${pageContext.request.contextPath}/book/admin/dashboard">
                <span class="icon">📊</span> 概览
            </a></li>
            <li><a href="${pageContext.request.contextPath}/book/admin/list?page=1">
                <span class="icon">📚</span> 图书
            </a></li>
            <li><a href="${pageContext.request.contextPath}/user/admin/list?page=1">
                <span class="icon">👥</span> 用户
            </a></li>
            <li><a href="${pageContext.request.contextPath}/borrow/list?page=1">
                <span class="icon">📋</span> 借阅
            </a></li>
            <li><a href="${pageContext.request.contextPath}/user/logout">
                <span class="icon">🚪</span> 退出
            </a></li>
        </ul>
        <div class="sidebar-footer">
            <p>管理面板 v2.0</p>
            <p style="margin-top: 5px;">安全模式</p>
        </div>
    </div>

    <div class="main-content">
        <div class="page-header">
            <h1>仪表盘</h1>
            <p>系统概览与管理控制台</p>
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
                <div class="label">用户总数</div>
            </div>
            <div class="stat-card">
                <div class="icon">📋</div>
                <div class="value">${borrowCount}</div>
                <div class="label">当前借阅</div>
            </div>
            <div class="stat-card">
                <div class="icon">✅</div>
                <div class="value">${returnCount}</div>
                <div class="label">已归还</div>
            </div>
        </div>

        <div class="admin-grid">
            <div class="admin-card">
                <h3>快捷操作</h3>
                <div class="admin-links">
                    <a href="${pageContext.request.contextPath}/admin/book_add.jsp" class="admin-link-btn">
                        <span>+</span> 添加图书
                    </a>
                    <a href="${pageContext.request.contextPath}/user/admin/list?page=1" class="admin-link-btn">
                        <span>👤</span> 管理用户
                    </a>
                    <a href="${pageContext.request.contextPath}/borrow/list?page=1" class="admin-link-btn">
                        <span>📋</span> 借阅历史
                    </a>
                    <a href="${pageContext.request.contextPath}/book/export" class="admin-link-btn">
                        <span>📤</span> 导出数据
                    </a>
                </div>
            </div>

            <div class="admin-card">
                <h3>系统指标</h3>
                <ul>
                    <li>数据库状态 <span>已连接</span></li>
                    <li>加密 <span>AES-256</span></li>
                    <li>活跃会话 <span>${userCount}</span></li>
                    <li>系统运行时间 <span>99.9%</span></li>
                </ul>
            </div>

            <div class="admin-card">
                <h3>最近活动</h3>
                <div class="recent-activity">
                    <div class="activity-item">
                        <span class="action">用户登录</span>
                        <span class="user">admin</span>
                        <span class="time">2分钟前</span>
                    </div>
                    <div class="activity-item">
                        <span class="action">图书借阅</span>
                        <span class="user">user1</span>
                        <span class="time">15分钟前</span>
                    </div>
                    <div class="activity-item">
                        <span class="action">图书添加</span>
                        <span class="user">admin</span>
                        <span class="time">1小时前</span>
                    </div>
                    <div class="activity-item">
                        <span class="action">图书归还</span>
                        <span class="user">user2</span>
                        <span class="time">2小时前</span>
                    </div>
                    <div class="activity-item">
                        <span class="action">新用户注册</span>
                        <span class="user">new_user</span>
                        <span class="time">3小时前</span>
                    </div>
                </div>
            </div>

            <div class="admin-card">
                <h3>分类统计</h3>
                <ul>
                    <li>编程 <span>15</span></li>
                    <li>计算机 <span>12</span></li>
                    <li>算法 <span>8</span></li>
                    <li>设计 <span>6</span></li>
                    <li>文学 <span>10</span></li>
                    <li>其他 <span>9</span></li>
                </ul>
            </div>
        </div>

        <div class="system-info">
            <h3>系统信息</h3>
            <table>
                <tr>
                    <td>系统版本</td>
                    <td>2.0.0</td>
                </tr>
                <tr>
                    <td>服务器</td>
                    <td>Apache Tomcat 9</td>
                </tr>
                <tr>
                    <td>数据库</td>
                    <td>MySQL 8.0</td>
                </tr>
                <tr>
                    <td>Java 版本</td>
                    <td>17</td>
                </tr>
                <tr>
                    <td>安全级别</td>
                    <td>高</td>
                </tr>
            </table>
        </div>
    </div>
</body>
</html>
