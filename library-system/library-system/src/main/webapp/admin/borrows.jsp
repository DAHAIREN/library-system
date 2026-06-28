<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>BORROW LOG - CONTROL CENTER</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            min-height: 100vh;
            font-family: 'Consolas', 'Monaco', monospace;
            overflow-x: hidden;
            background-image: 
                linear-gradient(rgba(0, 240, 255, 0.02) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 240, 255, 0.02) 1px, transparent 1px),
                linear-gradient(rgba(0, 240, 255, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 240, 255, 0.03) 1px, transparent 1px);
            background-size: 5px 5px, 5px 5px, 50px 50px, 50px 50px;
        }

        .scan-line {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, transparent, #a855f7, transparent);
            animation: scan 5s linear infinite;
            z-index: 1000;
            opacity: 0.2;
            pointer-events: none;
        }

        @keyframes scan {
            0% { transform: translateY(-100%); }
            100% { transform: translateY(100vh); }
        }

        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            width: 260px;
            height: 100vh;
            background: rgba(13, 17, 23, 0.98);
            backdrop-filter: blur(10px);
            border-right: 1px solid #30363d;
            padding: 30px 20px;
            z-index: 500;
            display: flex;
            flex-direction: column;
            box-shadow: 5px 0 30px rgba(0, 0, 0, 0.5);
        }

        .sidebar h2 {
            color: #00f0ff;
            font-size: 18px;
            text-transform: uppercase;
            letter-spacing: 4px;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #30363d;
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
            text-align: center;
        }

        .sidebar-nav {
            list-style: none;
            padding: 0;
            margin: 0;
            flex: 1;
        }

        .sidebar-nav li {
            margin-bottom: 8px;
        }

        .sidebar-nav a {
            display: block;
            padding: 14px 18px;
            color: #8b949e;
            text-decoration: none;
            font-size: 13px;
            letter-spacing: 1px;
            border-radius: 8px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            text-transform: uppercase;
        }

        .sidebar-nav a::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            width: 3px;
            height: 100%;
            background: #00f0ff;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .sidebar-nav a:hover,
        .sidebar-nav a.active {
            background: rgba(0, 240, 255, 0.08);
            color: #00f0ff;
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.1);
        }

        .sidebar-nav a:hover::before,
        .sidebar-nav a.active::before {
            opacity: 1;
        }

        .sidebar-nav a.active {
            font-weight: bold;
        }

        .sidebar-footer {
            padding-top: 20px;
            border-top: 1px solid #21262d;
        }

        .sidebar-footer p {
            color: #6e7681;
            font-size: 10px;
            letter-spacing: 2px;
            text-align: center;
            text-transform: uppercase;
        }

        .main-content {
            margin-left: 260px;
            padding: 40px;
            min-height: 100vh;
        }

        .page-header {
            margin-bottom: 40px;
            padding-bottom: 25px;
            border-bottom: 1px solid #21262d;
            position: relative;
        }

        .page-header::after {
            content: '';
            position: absolute;
            bottom: -1px;
            left: 0;
            width: 80px;
            height: 2px;
            background: linear-gradient(90deg, #a855f7, transparent);
        }

        .page-header h1 {
            color: #a855f7;
            font-size: 28px;
            text-transform: uppercase;
            letter-spacing: 5px;
            margin: 0;
            text-shadow: 0 0 30px rgba(0, 212, 255, 0.2);
        }

        .page-header h1::before {
            content: '[BORROWS] ';
            color: #00f0ff;
        }

        .page-header p {
            color: #6e7681;
            font-size: 12px;
            letter-spacing: 2px;
            margin-top: 10px;
            text-transform: uppercase;
        }

        .card {
            background: rgba(13, 17, 23, 0.95);
            border: 1px solid #30363d;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 0 40px rgba(0, 0, 0, 0.3);
            position: relative;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, #00f0ff, #a855f7, #00f0ff);
        }

        .card-header {
            background: #161b22;
            padding: 20px 30px;
            border-bottom: 1px solid #21262d;
            color: #00f0ff;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-weight: bold;
        }

        .table-container {
            padding: 30px;
            overflow-x: auto;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            background: #0d1117;
            border-radius: 8px;
            overflow: hidden;
            border: 1px solid #30363d;
        }

        .table th {
            background: #161b22;
            color: #a855f7;
            font-weight: bold;
            padding: 16px;
            text-align: left;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 11px;
            border-bottom: 2px solid #30363d;
            transition: all 0.3s ease;
        }

        .table th:hover {
            color: #00f0ff;
            background: rgba(0, 240, 255, 0.05);
        }

        .table td {
            padding: 16px;
            border-bottom: 1px solid #21262d;
            color: #8b949e;
            font-size: 13px;
            letter-spacing: 0.5px;
            font-family: 'Consolas', monospace;
            transition: all 0.3s ease;
        }

        .table tr:hover td {
            background: rgba(0, 240, 255, 0.03);
            color: #e6edf3;
        }

        .badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 2px;
            position: relative;
            overflow: hidden;
        }

        .badge-borrowed {
            background: rgba(210, 153, 34, 0.1);
            color: #d29922;
            border: 1px solid rgba(210, 153, 34, 0.3);
            animation: pulse-yellow 2s infinite;
        }

        .badge-borrowed::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #d29922;
        }

        .badge-returned {
            background: rgba(63, 185, 80, 0.1);
            color: #3fb950;
            border: 1px solid rgba(63, 185, 80, 0.3);
        }

        .badge-returned::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #3fb950;
        }

        @keyframes pulse-yellow {
            0%, 100% { box-shadow: 0 0 5px rgba(210, 153, 34, 0.2); }
            50% { box-shadow: 0 0 20px rgba(210, 153, 34, 0.4); }
        }

        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 30px;
            padding: 20px 0;
            border-top: 1px solid #21262d;
        }

        .pagination a,
        .pagination span {
            padding: 12px 20px;
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #8b949e;
            text-decoration: none;
            font-size: 12px;
            letter-spacing: 2px;
            text-transform: uppercase;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .pagination a::before,
        .pagination span::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0, 212, 255, 0.1), transparent);
            transition: left 0.5s ease;
        }

        .pagination a:hover::before,
        .pagination span.active::before {
            left: 100%;
        }

        .pagination a:hover,
        .pagination span.active {
            background: rgba(0, 212, 255, 0.1);
            border-color: #a855f7;
            color: #a855f7;
            box-shadow: 0 0 20px rgba(0, 212, 255, 0.2);
        }

        .alert {
            padding: 16px;
            border-radius: 8px;
            font-size: 12px;
            letter-spacing: 1px;
            margin-bottom: 20px;
            text-transform: uppercase;
            animation: fade-in 0.5s ease;
        }

        @keyframes fade-in {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .alert-danger {
            background: rgba(248, 81, 73, 0.1);
            border-left: 3px solid #f85149;
            color: #f85149;
        }

        .alert-success {
            background: rgba(0, 240, 255, 0.1);
            border-left: 3px solid #00f0ff;
            color: #00f0ff;
        }

        .hud-corner {
            position: absolute;
            width: 30px;
            height: 30px;
        }

        .hud-corner.tl {
            top: 0;
            left: 0;
            border-top: 2px solid #00f0ff;
            border-left: 2px solid #00f0ff;
        }

        .hud-corner.tr {
            top: 0;
            right: 0;
            border-top: 2px solid #00f0ff;
            border-right: 2px solid #00f0ff;
        }

        .hud-corner.bl {
            bottom: 0;
            left: 0;
            border-bottom: 2px solid #00f0ff;
            border-left: 2px solid #00f0ff;
        }

        .hud-corner.br {
            bottom: 0;
            right: 0;
            border-bottom: 2px solid #00f0ff;
            border-right: 2px solid #00f0ff;
        }

        .stats-bar {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: rgba(13, 17, 23, 0.95);
            border: 1px solid #30363d;
            border-radius: 12px;
            padding: 25px;
            position: relative;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(90deg, #00f0ff, #a855f7);
        }

        .stat-card:hover {
            border-color: #00f0ff;
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.1);
            transform: translateY(-5px);
        }

        .stat-card .value {
            font-size: 36px;
            font-weight: bold;
            color: #a855f7;
            text-shadow: 0 0 20px rgba(0, 212, 255, 0.3);
            font-family: 'Consolas', monospace;
        }

        .stat-card .label {
            font-size: 11px;
            color: #6e7681;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-top: 8px;
        }

        .stat-card .icon {
            position: absolute;
            top: 20px;
            right: 20px;
            font-size: 32px;
            opacity: 0.1;
        }
    </style>
</head>
<body>
    <div class="scan-line"></div>

    <div class="sidebar">
        <h2>CONTROL CENTER</h2>
        <ul class="sidebar-nav">
            <li><a href="${pageContext.request.contextPath}/book/admin/dashboard">📊 OVERVIEW</a></li>
            <li><a href="${pageContext.request.contextPath}/book/admin/list?page=1">📚 BOOKS</a></li>
            <li><a href="${pageContext.request.contextPath}/user/admin/list?page=1">👥 USERS</a></li>
            <li><a href="${pageContext.request.contextPath}/borrow/list?page=1" class="active">🔄 BORROWS</a></li>
            <li><a href="${pageContext.request.contextPath}/user/logout">🚪 LOGOUT</a></li>
        </ul>
        <div class="sidebar-footer">
            <p>SYSTEM v2.0</p>
            <p>AES-256 ENCRYPTED</p>
        </div>
    </div>

    <div class="main-content">
        <div class="page-header">
            <h1>BORROW LOG</h1>
            <p>Borrow records tracking terminal</p>
        </div>

        <div class="stats-bar">
            <div class="stat-card">
                <div class="icon">🔄</div>
                <div class="value">${totalBorrows}</div>
                <div class="label">Total Borrows</div>
            </div>
            <div class="stat-card">
                <div class="icon">📋</div>
                <div class="value">${activeBorrows}</div>
                <div class="label">Active Borrows</div>
            </div>
            <div class="stat-card">
                <div class="icon">✅</div>
                <div class="value">${returnedBorrows}</div>
                <div class="label">Returned</div>
            </div>
            <div class="stat-card">
                <div class="icon">📊</div>
                <div class="value">${page}/${totalPages}</div>
                <div class="label">Current Page</div>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">[!] ${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">[+] ${success}</div>
        </c:if>

        <div class="card">
            <div class="hud-corner tl"></div>
            <div class="hud-corner tr"></div>
            <div class="hud-corner bl"></div>
            <div class="hud-corner br"></div>

            <div class="card-header">Transaction Database Terminal</div>

            <div class="table-container">
                <table class="table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>USER</th>
                            <th>BOOK</th>
                            <th>BORROW_DATE</th>
                            <th>RETURN_DATE</th>
                            <th>STATUS</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="borrow" items="${borrows}">
                            <tr>
                                <td><c:out value="${borrow.id}"/></td>
                                <td><c:out value="${borrow.username}"/></td>
                                <td><c:out value="${borrow.bookTitle}"/></td>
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
                                            <span class="badge badge-borrowed">ACTIVE</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-returned">COMPLETED</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="pagination">
                <c:if test="${page > 1}">
                    <a href="${pageContext.request.contextPath}/borrow/list?page=${page - 1}">PREV</a>
                </c:if>
                <span class="active">PAGE ${page} / ${totalPages}</span>
                <c:if test="${page < totalPages}">
                    <a href="${pageContext.request.contextPath}/borrow/list?page=${page + 1}">NEXT</a>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>