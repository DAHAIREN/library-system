<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>图书目录 - 图书馆系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            min-height: 100vh;
            font-family: 'Consolas', 'Monaco', monospace;
        }

        .navbar {
            background: rgba(13, 17, 23, 0.95);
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
            content: '[BOOKS] ';
            color: #a855f7;
        }

        .search-section {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 30px;
        }

        .search-form {
            display: flex;
            gap: 15px;
            max-width: 600px;
            margin: 0 auto;
        }

        .search-form input {
            flex: 1;
            padding: 14px 20px;
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #e6edf3;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            outline: none;
            transition: all 0.3s ease;
        }

        .search-form input:focus {
            border-color: #00f0ff;
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.2);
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
        }

        .btn-primary {
            background: rgba(0, 212, 255, 0.1);
            border-color: #00f0ff;
            color: #00f0ff;
        }

        .btn-primary:hover {
            background: rgba(0, 240, 255, 0.2);
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.4);
        }

        .btn-secondary {
            background: #21262d;
            border-color: #30363d;
            color: #8b949e;
        }

        .btn-secondary:hover {
            border-color: #00f0ff;
            color: #00f0ff;
        }

        .book-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }

        .book-card {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.3s ease;
            position: relative;
        }

        .book-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(90deg, #00f0ff, #a855f7);
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .book-card:hover {
            border-color: #00f0ff;
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 240, 255, 0.1);
        }

        .book-card:hover::before {
            opacity: 1;
        }

        .book-header {
            background: #0d1117;
            padding: 20px;
            border-bottom: 1px solid #21262d;
        }

        .book-isbn {
            font-size: 11px;
            color: #6e7681;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        .book-title {
            font-size: 16px;
            color: #00f0ff;
            font-weight: bold;
            line-height: 1.4;
            margin: 0;
        }

        .book-body {
            padding: 20px;
        }

        .book-info {
            margin-bottom: 15px;
        }

        .book-info-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #21262d;
            font-size: 12px;
        }

        .book-info-row:last-child {
            border-bottom: none;
        }

        .book-info-label {
            color: #6e7681;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .book-info-value {
            color: #e6edf3;
        }

        .book-status {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .status-available {
            background: rgba(63, 185, 80, 0.1);
            color: #3fb950;
            border: 1px solid rgba(63, 185, 80, 0.3);
        }

        .status-unavailable {
            background: rgba(248, 81, 73, 0.1);
            color: #f85149;
            border: 1px solid rgba(248, 81, 73, 0.3);
        }

        .book-footer {
            padding: 15px 20px;
            background: #0d1117;
            border-top: 1px solid #21262d;
        }

        .book-price {
            font-size: 18px;
            color: #00f0ff;
            font-weight: bold;
        }

        .book-price::before {
            content: '$ ';
            color: #6e7681;
            font-size: 14px;
        }

        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 40px;
            padding: 20px 0;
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
        }

        .pagination a:hover,
        .pagination span.active {
            background: rgba(0, 240, 255, 0.1);
            border-color: #00f0ff;
            color: #00f0ff;
        }

        .sort-bar {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
            padding: 15px;
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
        }

        .sort-bar span {
            color: #8b949e;
            font-size: 14px;
        }

        .sort-bar a {
            color: #8b949e;
            text-decoration: none;
            font-size: 14px;
            padding: 5px 10px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .sort-bar a:hover {
            color: #00f0ff;
            background: rgba(0, 240, 255, 0.1);
        }

        .sort-bar a.active {
            color: #00f0ff;
            font-weight: bold;
            background: rgba(0, 240, 255, 0.15);
            border: 1px solid rgba(0, 240, 255, 0.3);
        }

        .no-results {
            text-align: center;
            padding: 60px 20px;
            color: #6e7681;
        }

        .no-results h3 {
            font-size: 18px;
            color: #8b949e;
            margin-bottom: 15px;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            font-size: 13px;
            letter-spacing: 1px;
            margin-bottom: 20px;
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

        .result-info {
            text-align: center;
            margin-bottom: 20px;
            color: #6e7681;
            font-size: 13px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">图书馆管理系统</a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/" >首页</a></li>
            <li><a href="${pageContext.request.contextPath}/book/list?page=1" class="active">图书</a></li>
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
            </c:if>
        </ul>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>图书目录</h1>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">[!] ${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">[+] ${success}</div>
        </c:if>

        <div class="search-section">
            <form action="${pageContext.request.contextPath}/book/search" method="get" class="search-form">
                <input type="text" name="keyword" placeholder="按书名、作者或ISBN搜索..." value="${keyword}">
                <button type="submit" class="btn btn-primary">SEARCH</button>
                <a href="${pageContext.request.contextPath}/book/list?page=1" class="btn btn-secondary">ALL BOOKS</a>
            </form>
        </div>

        <div class="sort-bar">
            <span>排序：</span>
            <a href="${pageContext.request.contextPath}/book/list?page=1&sort=title&order=${sortField == 'title' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
               class="${sortField == 'title' ? 'active' : ''}">
                标题 ${sortField == 'title' ? (sortOrder == 'ASC' ? '↑' : '↓') : ''}
            </a>
            <a href="${pageContext.request.contextPath}/book/list?page=1&sort=author&order=${sortField == 'author' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
               class="${sortField == 'author' ? 'active' : ''}">
                作者 ${sortField == 'author' ? (sortOrder == 'ASC' ? '↑' : '↓') : ''}
            </a>
            <a href="${pageContext.request.contextPath}/book/list?page=1&sort=price&order=${sortField == 'price' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
               class="${sortField == 'price' ? 'active' : ''}">
                价格 ${sortField == 'price' ? (sortOrder == 'ASC' ? '↑' : '↓') : ''}
            </a>
            <a href="${pageContext.request.contextPath}/book/list?page=1&sort=created_at&order=${sortField == 'created_at' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
               class="${sortField == 'created_at' ? 'active' : ''}">
                时间 ${sortField == 'created_at' ? (sortOrder == 'ASC' ? '↑' : '↓') : ''}
            </a>
        </div>

        <c:if test="${not empty keyword}">
            <div class="result-info">
                Search results for "<span style="color: #00f0ff;">${keyword}</span>" - Found ${books.size()} book(s)
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty books && books.size() > 0}">
                <div class="book-grid">
                    <c:forEach var="book" items="${books}">
                        <div class="book-card">
                            <div class="book-header">
                                <div class="book-isbn">ISBN: ${book.isbn}</div>
                                <h3 class="book-title">${book.title}</h3>
                            </div>
                            <div class="book-body">
                                <div class="book-info">
                                    <div class="book-info-row">
                                        <span class="book-info-label">Author</span>
                                        <span class="book-info-value">${book.author}</span>
                                    </div>
                                    <div class="book-info-row">
                                        <span class="book-info-label">Publisher</span>
                                        <span class="book-info-value">${book.publisher}</span>
                                    </div>
                                    <div class="book-info-row">
                                        <span class="book-info-label">Category</span>
                                        <span class="book-info-value">${book.category}</span>
                                    </div>
                                    <div class="book-info-row">
                                        <span class="book-info-label">Stock</span>
                                        <span class="book-info-value">
                                            <span class="book-status ${book.stock > 0 ? 'status-available' : 'status-unavailable'}">
                                                ${book.stock > 0 ? 'Available (' += book.stock += ')' : 'Unavailable'}
                                            </span>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="book-footer">
                                <div class="book-price">
                                    <c:choose>
                                        <c:when test="${book.price != null}">${book.price}</c:when>
                                        <c:otherwise>0.00</c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="no-results">
                    <h3>NO BOOKS FOUND</h3>
                    <p>请尝试调整搜索条件或浏览所有图书。</p>
                    <a href="${pageContext.request.contextPath}/book/list?page=1" class="btn btn-primary" style="display: inline-block; margin-top: 15px;">浏览所有图书</a>
                </div>
            </c:otherwise>
        </c:choose>

        <c:if test="${empty keyword}">
            <div class="pagination">
                <c:if test="${currentPage > 1}">
                    <a href="${pageContext.request.contextPath}/book/list?page=${currentPage - 1}&sort=${sortField}&order=${sortOrder}">&laquo; 上一页</a>
                </c:if>
                <span class="active">第 ${currentPage} 页 / 共 ${totalPages} 页</span>
                <c:if test="${currentPage < totalPages}">
                    <a href="${pageContext.request.contextPath}/book/list?page=${currentPage + 1}&sort=${sortField}&order=${sortOrder}">下一页 &raquo;</a>
                </c:if>
            </div>
        </c:if>
    </div>
</body>
</html>
