<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MY BORROWS - LIBRARY TERMINAL</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            min-height: 100vh;
            font-family: 'Consolas', 'Monaco', monospace;
            background-image: 
                linear-gradient(rgba(0, 240, 255, 0.02) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 240, 255, 0.02) 1px, transparent 1px),
                linear-gradient(rgba(0, 240, 255, 0.05) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 240, 255, 0.05) 1px, transparent 1px);
            background-size: 10px 10px, 10px 10px, 100px 100px, 100px 100px;
        }

        .scan-line {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 1px;
            background: linear-gradient(90deg, transparent, #00f0ff, transparent);
            animation: scan 5s linear infinite;
            z-index: 1000;
            opacity: 0.2;
            pointer-events: none;
        }

        @keyframes scan {
            0% { transform: translateY(-100%); }
            100% { transform: translateY(100vh); }
        }

        .navbar {
            background: rgba(13, 17, 23, 0.95);
            backdrop-filter: blur(10px);
            padding: 15px 30px;
            border-bottom: 1px solid #30363d;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 0 30px rgba(0, 0, 0, 0.5);
            position: sticky;
            top: 0;
            z-index: 100;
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
            position: relative;
        }

        .nav-links a:hover {
            background: rgba(0, 240, 255, 0.1);
            color: #00f0ff;
        }

        .nav-links a.active {
            background: rgba(0, 240, 255, 0.15);
            color: #00f0ff;
            border: 1px solid rgba(0, 240, 255, 0.3);
            box-shadow: 0 0 15px rgba(0, 240, 255, 0.1);
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px 20px;
            position: relative;
            z-index: 1;
        }

        .page-header {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #30363d;
            position: relative;
        }

        .page-header h1 {
            color: #00f0ff;
            font-size: 28px;
            text-transform: uppercase;
            letter-spacing: 4px;
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
        }

        .page-header h1::before {
            content: '[BORROW] ';
            color: #a855f7;
        }

        .page-header p {
            color: #8b949e;
            margin-top: 10px;
            font-size: 13px;
            letter-spacing: 1px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 30px;
            padding: 25px;
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 12px;
            position: relative;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .user-info::before,
        .user-info::after {
            content: '';
            position: absolute;
            width: 30px;
            height: 30px;
            border-color: #00f0ff;
            border-style: solid;
        }

        .user-info::before {
            top: 0;
            left: 0;
            border-width: 2px 0 0 2px;
        }

        .user-info::after {
            bottom: 0;
            right: 0;
            border-width: 0 2px 2px 0;
        }

        .user-info:hover {
            border-color: #00f0ff;
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.1);
        }

        .user-info .avatar {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #00f0ff, #a855f7);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: #0a0a0f;
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
            position: relative;
        }

        .user-info .avatar::before {
            content: '';
            position: absolute;
            top: -2px;
            left: -2px;
            right: -2px;
            bottom: -2px;
            border: 2px solid rgba(0, 240, 255, 0.5);
            border-radius: 14px;
            animation: pulse-glow 2s infinite;
        }

        @keyframes pulse-glow {
            0%, 100% { box-shadow: 0 0 5px rgba(0, 240, 255, 0.3); }
            50% { box-shadow: 0 0 20px rgba(0, 240, 255, 0.6); }
        }

        .user-info .details h2 {
            color: #a855f7;
            font-size: 20px;
            text-transform: uppercase;
            letter-spacing: 3px;
        }

        .user-info .details p {
            color: #8b949e;
            font-size: 13px;
            margin-top: 8px;
            letter-spacing: 1px;
        }

        .user-info .details p span {
            color: #00f0ff;
        }

        .stats-bar {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-item {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            position: relative;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .stat-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: linear-gradient(180deg, #00f0ff, #a855f7);
        }

        .stat-item:hover {
            border-color: #00f0ff;
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0, 240, 255, 0.1);
        }

        .stat-item .value {
            font-size: 36px;
            font-weight: bold;
            color: #00f0ff;
            font-family: 'Consolas', monospace;
            text-shadow: 0 0 10px rgba(0, 240, 255, 0.5);
        }

        .stat-item .label {
            font-size: 11px;
            color: #8b949e;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-top: 8px;
        }

        .stat-item .progress-bar {
            width: 100%;
            height: 3px;
            background: #21262d;
            border-radius: 2px;
            margin-top: 10px;
            overflow: hidden;
        }

        .stat-item .progress-bar-fill {
            height: 100%;
            background: linear-gradient(90deg, #00f0ff, #a855f7);
            border-radius: 2px;
            transition: width 0.5s ease;
        }

        .card {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            position: relative;
        }

        .card:hover {
            border-color: #a855f7;
            box-shadow: 0 0 30px rgba(0, 212, 255, 0.1);
        }

        .card-header {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 18px;
            font-weight: bold;
            color: #00f0ff;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #30363d;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .card-header::before {
            content: '> ';
            color: #a855f7;
        }

        .card-header .icon {
            font-size: 20px;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
        }

        .table th {
            background: #0d1117;
            color: #a855f7;
            font-weight: bold;
            padding: 14px 16px;
            text-align: left;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 11px;
            border-bottom: 2px solid #30363d;
            position: relative;
        }

        .table th:hover {
            color: #00f0ff;
            cursor: pointer;
        }

        .table th::after {
            content: ' ↑';
            font-size: 9px;
            opacity: 0.5;
        }

        .table td {
            padding: 14px 16px;
            border-bottom: 1px solid #21262d;
            color: #8b949e;
            font-size: 13px;
            transition: background 0.2s ease;
        }

        .table tr:hover td {
            background: rgba(0, 240, 255, 0.03);
            color: #e6edf3;
        }

        .badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .badge-borrowed {
            background: rgba(210, 153, 34, 0.1);
            color: #d29922;
            border: 1px solid rgba(210, 153, 34, 0.3);
            box-shadow: 0 0 10px rgba(210, 153, 34, 0.1);
        }

        .badge-returned {
            background: rgba(63, 185, 80, 0.1);
            color: #3fb950;
            border: 1px solid rgba(63, 185, 80, 0.3);
            box-shadow: 0 0 10px rgba(63, 185, 80, 0.1);
        }

        .btn-sm {
            padding: 8px 16px;
            font-size: 11px;
            letter-spacing: 1px;
        }

        .empty-state {
            text-align: center;
            padding: 80px 20px;
        }

        .empty-state .icon {
            font-size: 80px;
            color: #30363d;
            margin-bottom: 20px;
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .empty-state h3 {
            color: #8b949e;
            font-size: 18px;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 3px;
        }

        .empty-state p {
            color: #6e7681;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 3px solid;
            position: relative;
        }

        .alert-success {
            background: rgba(63, 185, 80, 0.1);
            border-color: #3fb950;
            color: #3fb950;
        }

        .alert-danger {
            background: rgba(248, 81, 73, 0.1);
            border-color: #f85149;
            color: #f85149;
        }

        .alert::before {
            content: '[!] ';
            font-weight: bold;
        }

        .table-container {
            overflow-x: auto;
        }

        .footer-info {
            text-align: center;
            padding: 30px;
            color: #6e7681;
            font-size: 11px;
            letter-spacing: 2px;
            margin-top: 40px;
            border-top: 1px solid #21262d;
        }
    </style>
</head>
<body>
    <div class="scan-line"></div>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">图书馆管理系统</a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/" >首页</a></li>
            <li><a href="${pageContext.request.contextPath}/book/list?page=1">图书</a></li>
            <li><a href="${pageContext.request.contextPath}/borrow/my" class="active">我的借阅</a></li>
            <li><a href="${pageContext.request.contextPath}/profile.jsp">个人中心</a></li>
            <c:if test="${sessionScope.user.role == 1}">
                <li><a href="${pageContext.request.contextPath}/book/admin/dashboard">管理</a></li>
            </c:if>
            <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
        </ul>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>我的借阅</h1>
            <p>借阅历史与管理控制台</p>
        </div>

        <div class="user-info">
            <div class="avatar">
                <c:choose>
                    <c:when test="${not empty sessionScope.user.avatar}">
                        <img src="${pageContext.request.contextPath}${sessionScope.user.avatar}" alt="头像" style="width: 100%; height: 100%; border-radius: 12px; object-fit: cover;">
                    </c:when>
                    <c:otherwise>👤</c:otherwise>
                </c:choose>
            </div>
            <div class="details">
                <h2><c:out value="${sessionScope.user.username}"/></h2>
                <p>角色: <span><c:out value="${sessionScope.user.role == 1 ? '管理员' : '普通用户'}"/></span> | ID: <span><c:out value="${sessionScope.user.id}"/></span></p>
            </div>
        </div>

        <div class="stats-bar">
            <div class="stat-item">
                <div class="value">${borrowCount}</div>
                <div class="label">当前借阅</div>
                <div class="progress-bar">
                    <div class="progress-bar-fill" style="width: ${totalCount > 0 ? (borrowCount * 100 / totalCount) : 0}%"></div>
                </div>
            </div>
            <div class="stat-item">
                <div class="value">${returnCount}</div>
                <div class="label">已归还</div>
                <div class="progress-bar">
                    <div class="progress-bar-fill" style="width: ${totalCount > 0 ? (returnCount * 100 / totalCount) : 0}%"></div>
                </div>
            </div>
            <div class="stat-item">
                <div class="value">${totalCount}</div>
                <div class="label">总借阅数</div>
                <div class="progress-bar">
                    <div class="progress-bar-fill" style="width: 100%"></div>
                </div>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <span class="icon">📋</span> 借阅记录
            </div>
            <div class="table-container">
                <c:choose>
                    <c:when test="${empty borrows}">
                        <div class="empty-state">
                            <div class="icon">📭</div>
                            <h3>暂无借阅记录</h3>
                            <p>您的借阅历史为空，快去浏览图书馆吧。</p>
                            <a href="${pageContext.request.contextPath}/book/list?page=1" class="btn btn-primary">浏览图书</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>图书ID</th>
                                    <th>书名</th>
                                    <th>作者</th>
                                    <th>借阅日期</th>
                                    <th>归还日期</th>
                                    <th>状态</th>
                                    <th>操作</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="borrow" items="${borrows}">
                                    <tr>
                                        <td><c:out value="${borrow.bookId}"/></td>
                                        <td><c:out value="${borrow.bookTitle}"/></td>
                                        <td><c:out value="${borrow.bookAuthor}"/></td>
                                        <td><c:out value="${borrow.borrowDate}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty borrow.returnDate}">
                                                    <c:out value="${borrow.returnDate}"/>
                                                </c:when>
                                                <c:otherwise>-</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${borrow.status == 1}">
                                                    <span class="badge badge-borrowed">借阅中</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-returned">已归还</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:if test="${borrow.status == 1}">
                                                <a href="${pageContext.request.contextPath}/borrow/return?id=${borrow.id}&csrf_token=${sessionScope.csrf_token}" class="btn btn-sm btn-success">归还</a>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="footer-info">
        系统状态: 在线 | 加密: AES-256 | 借阅: 安全
    </div>
</body>
</html>