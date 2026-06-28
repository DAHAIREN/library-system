<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>借阅确认 - 图书馆终端</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            font-family: 'Consolas', 'Monaco', monospace;
            overflow: hidden;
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
            height: 2px;
            background: linear-gradient(90deg, transparent, #00f0ff, transparent);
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
            overflow: hidden;
            z-index: 0;
            pointer-events: none;
        }

        .matrix-bg span {
            display: inline-block;
            color: rgba(0, 240, 255, 0.05);
            font-size: 12px;
            animation: matrix-fall 8s linear infinite;
            position: absolute;
            font-family: 'Consolas', monospace;
        }

        @keyframes matrix-fall {
            0% { transform: translateY(-100%); opacity: 1; }
            100% { transform: translateY(100vh); opacity: 0; }
        }

        .borrow-container {
            position: relative;
            z-index: 1;
            background: rgba(13, 17, 23, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid #30363d;
            border-radius: 16px;
            padding: 50px;
            max-width: 550px;
            width: 100%;
            box-shadow: 
                0 0 60px rgba(0, 240, 255, 0.08),
                inset 0 0 80px rgba(0, 0, 0, 0.5);
            overflow: hidden;
        }

        .borrow-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(90deg, transparent, #00f0ff, #a855f7, transparent);
            border-radius: 16px 16px 0 0;
        }

        .borrow-container::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 1px;
            background: linear-gradient(90deg, transparent, #00f0ff, transparent);
        }

        .hud-corner {
            position: absolute;
            width: 40px;
            height: 40px;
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
            gap: 8px;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #30363d;
        }

        .terminal-dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            position: relative;
        }

        .terminal-dot.red { background: #f85149; }
        .terminal-dot.yellow { background: #d29922; }
        .terminal-dot.green { 
            background: #3fb950; 
            animation: blink-dot 2s infinite;
        }

        @keyframes blink-dot {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        .terminal-title {
            color: #8b949e;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 3px;
            margin-left: 15px;
        }

        .book-icon {
            text-align: center;
            font-size: 72px;
            margin-bottom: 25px;
            color: #a855f7;
            animation: float-icon 4s ease-in-out infinite;
        }

        @keyframes float-icon {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-10px) rotate(2deg); }
        }

        .book-title {
            font-size: 24px;
            color: #00f0ff;
            text-align: center;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-weight: bold;
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
        }

        .book-author {
            color: #a855f7;
            text-align: center;
            margin-bottom: 35px;
            font-size: 14px;
            letter-spacing: 2px;
        }

        .book-author::before {
            content: '[AUTHOR] ';
            color: #6e7681;
        }

        .book-info {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 35px;
        }

        .info-item {
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            padding: 18px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .info-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 3px;
            height: 100%;
            background: #a855f7;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .info-item:hover {
            border-color: #a855f7;
            box-shadow: 0 0 20px rgba(0, 212, 255, 0.1);
            transform: translateY(-2px);
        }

        .info-item:hover::before {
            opacity: 1;
        }

        .info-item .label {
            display: block;
            color: #6e7681;
            font-size: 10px;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }

        .info-item .value {
            color: #e6edf3;
            font-size: 15px;
            font-weight: bold;
            letter-spacing: 1px;
            font-family: 'Consolas', monospace;
        }

        .info-item .value.highlight {
            color: #00f0ff;
            text-shadow: 0 0 10px rgba(0, 240, 255, 0.5);
        }

        .info-item .value.warning {
            color: #d29922;
            text-shadow: 0 0 10px rgba(210, 153, 34, 0.5);
        }

        .info-item .value.danger {
            color: #f85149;
            text-shadow: 0 0 10px rgba(248, 81, 73, 0.5);
        }

        .btn-borrow {
            width: 100%;
            padding: 16px;
            background: transparent;
            border: 2px solid #00f0ff;
            color: #00f0ff;
            font-family: 'Consolas', monospace;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            border-radius: 8px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 4px;
            margin-bottom: 15px;
            position: relative;
            overflow: hidden;
        }

        .btn-borrow::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0, 240, 255, 0.2), transparent);
            transition: left 0.5s ease;
        }

        .btn-borrow:hover::before {
            left: 100%;
        }

        .btn-borrow:hover {
            background: rgba(0, 240, 255, 0.1);
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.4);
            text-shadow: 0 0 20px #00f0ff;
            transform: scale(1.02);
        }

        .btn-borrow:disabled {
            border-color: #30363d;
            color: #6e7681;
            cursor: not-allowed;
            box-shadow: none;
            text-shadow: none;
            transform: none;
        }

        .btn-back {
            display: block;
            text-align: center;
            color: #a855f7;
            text-decoration: none;
            font-size: 12px;
            letter-spacing: 2px;
            transition: all 0.3s ease;
            padding: 12px;
            border: 1px solid #30363d;
            border-radius: 8px;
            text-transform: uppercase;
        }

        .btn-back:hover {
            color: #00f0ff;
            border-color: #00f0ff;
            background: rgba(0, 240, 255, 0.05);
        }

        .alert-danger {
            background: rgba(248, 81, 73, 0.1);
            border-left: 3px solid #f85149;
            padding: 14px;
            color: #f85149;
            font-size: 12px;
            margin-bottom: 20px;
            border-radius: 0 8px 8px 0;
            letter-spacing: 1px;
        }

        .alert-danger::before {
            content: '[!] ERROR: ';
            font-weight: bold;
        }

        .confirm-panel {
            background: rgba(0, 240, 255, 0.05);
            border: 1px solid rgba(0, 240, 255, 0.2);
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 25px;
            position: relative;
        }

        .confirm-panel::before {
            content: '';
            position: absolute;
            top: -1px;
            left: -1px;
            right: -1px;
            height: 1px;
            background: linear-gradient(90deg, transparent, #00f0ff, transparent);
            border-radius: 8px 8px 0 0;
        }

        .confirm-panel p {
            color: #8b949e;
            font-size: 12px;
            line-height: 1.8;
            letter-spacing: 0.5px;
        }

        .confirm-panel p strong {
            color: #00f0ff;
        }

        .system-status-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            margin-top: 20px;
            border-top: 1px solid #21262d;
            font-size: 10px;
            color: #6e7681;
            letter-spacing: 1px;
        }

        .system-status-bar span {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .system-status-bar .status-dot {
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: #00f0ff;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }
    </style>
</head>
<body>
    <div class="scan-line"></div>
    <div class="matrix-bg" id="matrixBg"></div>

    <div class="borrow-container">
        <div class="hud-corner tl"></div>
        <div class="hud-corner tr"></div>
        <div class="hud-corner bl"></div>
        <div class="hud-corner br"></div>

        <div class="terminal-header">
            <div class="terminal-dot red"></div>
            <div class="terminal-dot yellow"></div>
            <div class="terminal-dot green"></div>
            <span class="terminal-title">BORROW TERMINAL v2.0</span>
        </div>

        <div class="book-icon">📚</div>
        <h1 class="book-title"><c:out value="${book.title}"/></h1>
        <p class="book-author"><c:out value="${book.author}"/></p>

        <div class="book-info">
            <div class="info-item">
                <div class="label">ISBN</div>
                <div class="value"><c:out value="${book.isbn}"/></div>
            </div>
            <div class="info-item">
                <div class="label">出版社</div>
                <div class="value"><c:out value="${book.publisher}"/></div>
            </div>
            <div class="info-item">
                <div class="label">分类</div>
                <div class="value highlight"><c:out value="${book.category}"/></div>
            </div>
            <div class="info-item">
                <div class="label">价格</div>
                <div class="value">¥<c:out value="${book.price}"/></div>
            </div>
            <div class="info-item">
                <div class="label">库存</div>
                <div class="value <c:choose><c:when test="${book.stock > 5}">highlight</c:when><c:when test="${book.stock > 0}">warning</c:when><c:otherwise>danger</c:otherwise></c:choose>">
                    <c:choose>
                        <c:when test="${book.stock > 0}">
                            <c:out value="${book.stock}"/> 可借
                        </c:when>
                        <c:otherwise>已借完</c:otherwise>
                    </c:choose>
                </div>
            </div>
            <div class="info-item">
                <div class="label">出版日期</div>
                <div class="value"><c:out value="${book.publishDate}"/></div>
            </div>
        </div>

        <div class="confirm-panel">
            <p><strong>确认借阅：</strong>您即将借阅此书。
               此交易将被记录和加密。您的账户将更新新的借阅记录。
               所有数据均受 AES-256 加密保护。</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert-danger">${error}</div>
        </c:if>

        <c:choose>
            <c:when test="${book.stock > 0}">
                <form action="${pageContext.request.contextPath}/borrow/borrow" method="post">
                    <input type="hidden" name="csrf_token" value="${sessionScope.csrf_token}">
                    <input type="hidden" name="bookId" value="<c:out value="${bookId}"/>">
                    <button type="submit" class="btn-borrow">确认借阅</button>
                </form>
            </c:when>
            <c:otherwise>
                <button class="btn-borrow" disabled>库存不足</button>
            </c:otherwise>
        </c:choose>

        <a href="${pageContext.request.contextPath}/book/list?page=1" class="btn-back">返回图书馆</a>

        <div class="system-status-bar">
            <span><span class="status-dot"></span> 系统在线</span>
            <span>加密: AES-256</span>
            <span>协议: 安全</span>
        </div>
    </div>

    <script>
        function generateMatrix() {
            const container = document.getElementById('matrixBg');
            const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789@#$%^&*()<>{}[]+=_-';
            
            for (let i = 0; i < 30; i++) {
                const span = document.createElement('span');
                span.textContent = chars[Math.floor(Math.random() * chars.length)];
                span.style.left = Math.random() * 100 + '%';
                span.style.top = Math.random() * -100 + '%';
                span.style.animationDuration = (6 + Math.random() * 8) + 's';
                span.style.animationDelay = Math.random() * 4 + 's';
                span.style.fontSize = (10 + Math.random() * 8) + 'px';
                container.appendChild(span);
            }
        }

        generateMatrix();
    </script>
</body>
</html>