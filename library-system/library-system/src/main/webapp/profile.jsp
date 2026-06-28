<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MY PROFILE - LIBRARY SYSTEM</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            min-height: 100vh;
            font-family: 'Consolas', 'Monaco', monospace;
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
            max-width: 600px;
            margin: 0 auto;
            padding: 40px 20px;
        }

        .page-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .page-header h1 {
            color: #00f0ff;
            font-size: 28px;
            text-transform: uppercase;
            letter-spacing: 4px;
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
        }

        .page-header h1::before {
            content: '[PROFILE] ';
            color: #a855f7;
        }

        .profile-card {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 0 40px rgba(0, 0, 0, 0.3);
            position: relative;
        }

        .profile-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, #00f0ff, #a855f7, #00f0ff);
        }

        .avatar-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .avatar-container {
            position: relative;
            display: inline-block;
            margin-bottom: 20px;
        }

        .avatar {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 3px solid #00f0ff;
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.3);
            object-fit: cover;
            background: linear-gradient(135deg, #00f0ff, #a855f7);
        }

        .avatar-placeholder {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 3px solid #00f0ff;
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 60px;
            background: linear-gradient(135deg, #00f0ff, #a855f7);
            color: #0a0a0f;
        }

        .upload-btn {
            display: inline-block;
            padding: 12px 24px;
            background: linear-gradient(135deg, #00f0ff, #0080ff);
            color: #000;
            border: none;
            border-radius: 8px;
            font-size: 13px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 2px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
        }

        .upload-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.5);
        }

        #avatarInput {
            display: none;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            color: #8b949e;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 8px;
        }

        .form-group input {
            width: 100%;
            padding: 14px;
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #c9d1d9;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-group input:focus {
            outline: none;
            border-color: #00f0ff;
            box-shadow: 0 0 15px rgba(0, 240, 255, 0.2);
        }

        .form-group input:disabled {
            background: #161b22;
            color: #6e7681;
            cursor: not-allowed;
        }

        .btn {
            padding: 14px 30px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 2px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-family: 'Consolas', 'Monaco', monospace;
        }

        .btn-primary {
            background: linear-gradient(135deg, #00f0ff, #0080ff);
            color: #000;
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.5);
        }

        .btn-secondary {
            background: #21262d;
            color: #00f0ff;
            border: 1px solid #00f0ff;
        }

        .btn-secondary:hover {
            background: rgba(0, 240, 255, 0.1);
        }

        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13px;
            letter-spacing: 1px;
        }

        .alert-success {
            background: rgba(63, 185, 80, 0.1);
            border-left: 3px solid #3fb950;
            color: #3fb950;
        }

        .alert-danger {
            background: rgba(248, 81, 73, 0.1);
            border-left: 3px solid #f85149;
            color: #f85149;
        }

        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-box {
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 20px;
            text-align: center;
        }

        .stat-box .value {
            font-size: 24px;
            font-weight: bold;
            color: #00f0ff;
            font-family: 'Consolas', monospace;
        }

        .stat-box .label {
            font-size: 11px;
            color: #6e7681;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">图书馆管理系统</a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/">首页</a></li>
            <li><a href="${pageContext.request.contextPath}/book/list?page=1">图书</a></li>
            <li><a href="${pageContext.request.contextPath}/borrow/my">我的借阅</a></li>
            <li><a href="${pageContext.request.contextPath}/profile.jsp" class="active">个人中心</a></li>
            <c:if test="${sessionScope.user.role == 1}">
                <li><a href="${pageContext.request.contextPath}/book/admin/dashboard">管理</a></li>
            </c:if>
            <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
        </ul>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>我的资料</h1>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">[!] ${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">[+] ${success}</div>
        </c:if>

        <div class="stats-row">
            <div class="stat-box">
                <div class="value">${borrowCount}</div>
                <div class="label">当前借阅</div>
            </div>
            <div class="stat-box">
                <div class="value">${returnCount}</div>
                <div class="label">已完成</div>
            </div>
            <div class="stat-box">
                <div class="value">${totalCount}</div>
                <div class="label">总计</div>
            </div>
        </div>

        <div class="profile-card">
            <div class="avatar-section">
                <div class="avatar-container">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user.avatar}">
                            <img src="${pageContext.request.contextPath}${sessionScope.user.avatar}" alt="头像" class="avatar">
                        </c:when>
                        <c:otherwise>
                            <div class="avatar-placeholder">👤</div>
                        </c:otherwise>
                    </c:choose>
                </div>
                <form action="${pageContext.request.contextPath}/user/updateAvatar" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="csrf_token" value="${sessionScope.csrf_token}">
                    <input type="file" id="avatarInput" name="avatar" accept="image/jpeg,image/png,image/gif" onchange="this.form.submit()">
                    <label for="avatarInput" class="upload-btn">更换头像</label>
                </form>
            </div>

            <form action="${pageContext.request.contextPath}/user/updateProfile" method="post">
                <input type="hidden" name="csrf_token" value="${sessionScope.csrf_token}">
                
                <div class="form-group">
                    <label>用户名</label>
                    <input type="text" value="<c:out value="${sessionScope.user.username}"/>" disabled>
                </div>

                <div class="form-group">
                    <label>邮箱</label>
                    <input type="email" name="email" value="<c:out value="${sessionScope.user.email}"/>" required>
                </div>

                <div class="form-group">
                    <label>角色</label>
                    <input type="text" value="<c:out value="${sessionScope.user.role == 1 ? '管理员' : '普通用户'}"/>" disabled>
                </div>

                <div class="form-group">
                    <label>注册时间</label>
                    <input type="text" value="<c:out value="${sessionScope.user.createdAt}"/>" disabled>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%;">更新资料</button>
            </form>
        </div>
    </div>
</body>
</html>