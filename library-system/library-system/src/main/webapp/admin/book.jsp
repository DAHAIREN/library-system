<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>BOOK MANAGEMENT - CONTROL CENTER</title>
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
            background: linear-gradient(90deg, #00f0ff, transparent);
        }

        .page-header h1 {
            color: #00f0ff;
            font-size: 28px;
            text-transform: uppercase;
            letter-spacing: 5px;
            margin: 0;
            text-shadow: 0 0 30px rgba(0, 240, 255, 0.2);
        }

        .page-header h1::before {
            content: '[LIBRARY] ';
            color: #a855f7;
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
            background: linear-gradient(90deg, #a855f7, #00f0ff, #a855f7);
        }

        .card-header {
            background: #161b22;
            padding: 20px 30px;
            border-bottom: 1px solid #21262d;
            color: #a855f7;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-weight: bold;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-header .action-btn {
            display: flex;
            gap: 12px;
        }

        .search-bar {
            display: flex;
            gap: 12px;
        }

        .search-bar input {
            flex: 1;
            padding: 14px 18px;
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #e6edf3;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            letter-spacing: 1px;
            outline: none;
            transition: all 0.3s ease;
        }

        .search-bar input:focus {
            border-color: #a855f7;
            box-shadow: 0 0 20px rgba(0, 212, 255, 0.2), inset 0 0 20px rgba(0, 212, 255, 0.05);
        }

        .search-bar input::placeholder {
            color: #484f58;
            letter-spacing: 2px;
        }

        .btn {
            padding: 12px 24px;
            font-family: 'Consolas', monospace;
            font-size: 12px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 2px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.1), transparent);
            transition: left 0.5s ease;
        }

        .btn:hover::before {
            left: 100%;
        }

        .btn-primary {
            background: rgba(0, 212, 255, 0.1);
            border-color: #a855f7;
            color: #a855f7;
        }

        .btn-primary:hover {
            background: rgba(0, 212, 255, 0.2);
            box-shadow: 0 0 30px rgba(0, 212, 255, 0.4);
            text-shadow: 0 0 20px #a855f7;
        }

        .btn-success {
            background: rgba(0, 240, 255, 0.1);
            border-color: #00f0ff;
            color: #00f0ff;
        }

        .btn-success:hover {
            background: rgba(0, 240, 255, 0.2);
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.4);
            text-shadow: 0 0 20px #00f0ff;
            transform: translateY(-2px);
        }

        .btn-warning {
            background: rgba(210, 153, 34, 0.1);
            border-color: #d29922;
            color: #d29922;
        }

        .btn-warning:hover {
            background: rgba(210, 153, 34, 0.2);
            box-shadow: 0 0 20px rgba(210, 153, 34, 0.3);
        }

        .btn-danger {
            background: rgba(248, 81, 73, 0.1);
            border-color: #f85149;
            color: #f85149;
        }

        .btn-danger:hover {
            background: rgba(248, 81, 73, 0.2);
            box-shadow: 0 0 20px rgba(248, 81, 73, 0.3);
        }

        .btn-sm {
            padding: 8px 16px;
            font-size: 11px;
            letter-spacing: 1px;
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
            position: relative;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .table th:hover {
            color: #00f0ff;
            background: rgba(0, 240, 255, 0.05);
        }

        .table th::after {
            content: ' ↕';
            font-size: 10px;
            opacity: 0.5;
            margin-left: 4px;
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

        .badge-success {
            background: rgba(63, 185, 80, 0.1);
            color: #3fb950;
            border: 1px solid rgba(63, 185, 80, 0.3);
        }

        .badge-success::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #3fb950;
        }

        .badge-warning {
            background: rgba(210, 153, 34, 0.1);
            color: #d29922;
            border: 1px solid rgba(210, 153, 34, 0.3);
        }

        .badge-warning::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #d29922;
        }

        .badge-danger {
            background: rgba(248, 81, 73, 0.1);
            color: #f85149;
            border: 1px solid rgba(248, 81, 73, 0.3);
        }

        .badge-danger::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #f85149;
        }

        .badge-info {
            background: rgba(88, 166, 255, 0.1);
            color: #58a6ff;
            border: 1px solid rgba(88, 166, 255, 0.3);
        }

        .badge-info::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #58a6ff;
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
            background: linear-gradient(90deg, transparent, rgba(0, 240, 255, 0.1), transparent);
            transition: left 0.5s ease;
        }

        .pagination a:hover::before,
        .pagination span.active::before {
            left: 100%;
        }

        .pagination a:hover,
        .pagination span.active {
            background: rgba(0, 240, 255, 0.1);
            border-color: #00f0ff;
            color: #00f0ff;
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.2);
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
            background: linear-gradient(90deg, #a855f7, #00f0ff);
        }

        .stat-card:hover {
            border-color: #a855f7;
            box-shadow: 0 0 30px rgba(0, 212, 255, 0.1);
            transform: translateY(-5px);
        }

        .stat-card .value {
            font-size: 36px;
            font-weight: bold;
            color: #00f0ff;
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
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
            <li><a href="${pageContext.request.contextPath}/book/admin/list?page=1" class="active">📚 BOOKS</a></li>
            <li><a href="${pageContext.request.contextPath}/user/admin/list?page=1">👥 USERS</a></li>
            <li><a href="${pageContext.request.contextPath}/borrow/list?page=1">🔄 BORROWS</a></li>
            <li><a href="${pageContext.request.contextPath}/user/logout">🚪 LOGOUT</a></li>
        </ul>
        <div class="sidebar-footer">
            <p>SYSTEM v2.0</p>
            <p>AES-256 ENCRYPTED</p>
        </div>
    </div>

    <div class="main-content">
        <div class="page-header">
            <h1>BOOK MANAGEMENT</h1>
            <p>Library catalog administration terminal</p>
        </div>

        <div class="stats-bar">
            <div class="stat-card">
                <div class="icon">📚</div>
                <div class="value">${totalBooks}</div>
                <div class="label">Total Books</div>
            </div>
            <div class="stat-card">
                <div class="icon">📖</div>
                <div class="value">${availableBooks}</div>
                <div class="label">Available</div>
            </div>
            <div class="stat-card">
                <div class="icon">🔍</div>
                <div class="value">${categories}</div>
                <div class="label">Categories</div>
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

            <div class="card-header">
                <span>Book Database Terminal</span>
                <div class="action-btn">
                    <form action="${pageContext.request.contextPath}/book/search" method="get" class="search-bar" style="flex: 1; max-width: 400px;">
                        <input type="text" name="keyword" placeholder="SEARCH_BY_TITLE_OR_AUTHOR" value="${keyword}">
                        <button type="submit" class="btn btn-primary">SEARCH</button>
                    </form>
                    <a href="${pageContext.request.contextPath}/admin/book_add.jsp" class="btn btn-success">+ ADD BOOK</a>
                </div>
            </div>

            <div class="table-container">
                <table class="table" id="bookTable">
                    <thead>
                        <tr>
                            <th onclick="sortTable(0)">ISBN</th>
                            <th onclick="sortTable(1)">TITLE</th>
                            <th onclick="sortTable(2)">AUTHOR</th>
                            <th onclick="sortTable(3)">PUBLISHER</th>
                            <th onclick="sortTable(4)">CATEGORY</th>
                            <th onclick="sortTable(5)">PRICE</th>
                            <th onclick="sortTable(6)">STOCK</th>
                            <th>ACTIONS</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="book" items="${books}">
                            <tr>
                                <td><c:out value="${book.isbn}"/></td>
                                <td><c:out value="${book.title}"/></td>
                                <td><c:out value="${book.author}"/></td>
                                <td><c:out value="${book.publisher}"/></td>
                                <td><span class="badge badge-info"><c:out value="${book.category}"/></span></td>
                                <td>¥<c:out value="${book.price}"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${book.stock > 5}">
                                            <span class="badge badge-success"><c:out value="${book.stock}"/></span>
                                        </c:when>
                                        <c:when test="${book.stock > 0}">
                                            <span class="badge badge-warning"><c:out value="${book.stock}"/></span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-danger">OUT OF STOCK</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/book/edit?id=${book.id}" class="btn btn-sm btn-warning">EDIT</a>
                                    <a href="${pageContext.request.contextPath}/book/delete?id=${book.id}&csrf_token=${sessionScope.csrf_token}" class="btn btn-sm btn-danger" onclick="return confirm('[!] WARNING: This action is irreversible. Continue?')">DELETE</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="pagination">
                <c:if test="${page > 1}">
                    <a href="${pageContext.request.contextPath}/book/admin/list?page=${page - 1}">PREV</a>
                </c:if>
                <span class="active">PAGE ${page} / ${totalPages}</span>
                <c:if test="${page < totalPages}">
                    <a href="${pageContext.request.contextPath}/book/admin/list?page=${page + 1}">NEXT</a>
                </c:if>
            </div>
        </div>
    </div>

    <script>
        function sortTable(columnIndex) {
            const table = document.getElementById('bookTable');
            const tbody = table.tBodies[0];
            const rows = Array.from(tbody.rows);
            
            rows.sort((a, b) => {
                const cellA = a.cells[columnIndex].textContent.trim();
                const cellB = b.cells[columnIndex].textContent.trim();
                
                if (!isNaN(cellA) && !isNaN(cellB)) {
                    return parseFloat(cellA) - parseFloat(cellB);
                }
                
                return cellA.localeCompare(cellB);
            });
            
            rows.forEach(row => tbody.appendChild(row));
        }
    </script>
</body>
</html>