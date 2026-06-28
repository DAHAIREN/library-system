<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>FILE UPLOAD - CONTROL CENTER</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #0a0a0f;
            min-height: 100vh;
            font-family: 'Consolas', 'Monaco', monospace;
            overflow-x: hidden;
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

        .sidebar-nav a:hover {
            color: #00f0ff;
            background: rgba(0, 240, 255, 0.1);
        }

        .sidebar-nav a.active {
            color: #00f0ff;
            background: rgba(0, 240, 255, 0.15);
            border-left: 3px solid #00f0ff;
        }

        .sidebar-nav a.active::after {
            content: '';
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            width: 6px;
            height: 6px;
            background: #00f0ff;
            border-radius: 50%;
            box-shadow: 0 0 10px #00f0ff;
        }

        .main-content {
            margin-left: 260px;
            padding: 40px;
            min-height: 100vh;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
            padding-bottom: 20px;
            border-bottom: 1px solid #30363d;
        }

        .page-header h1 {
            color: #00f0ff;
            font-size: 24px;
            text-transform: uppercase;
            letter-spacing: 3px;
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
        }

        .upload-container {
            max-width: 800px;
            margin: 0 auto;
        }

        .upload-section {
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 30px;
            transition: all 0.3s ease;
        }

        .upload-section:hover {
            border-color: #00f0ff;
            box-shadow: 0 0 30px rgba(0, 240, 255, 0.1);
        }

        .upload-section h3 {
            color: #00f0ff;
            font-size: 16px;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #30363d;
        }

        .upload-form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .file-input-wrapper {
            position: relative;
            overflow: hidden;
            border: 2px dashed #30363d;
            border-radius: 8px;
            padding: 40px;
            text-align: center;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .file-input-wrapper:hover {
            border-color: #00f0ff;
            background: rgba(0, 240, 255, 0.05);
        }

        .file-input-wrapper input[type="file"] {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            opacity: 0;
            cursor: pointer;
        }

        .file-input-wrapper .upload-icon {
            font-size: 48px;
            color: #00f0ff;
            margin-bottom: 15px;
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.5);
        }

        .file-input-wrapper .upload-text {
            color: #8b949e;
            font-size: 14px;
        }

        .file-input-wrapper .upload-hint {
            color: #6e7681;
            font-size: 12px;
            margin-top: 5px;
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

        .result-message {
            margin-top: 20px;
            padding: 15px 20px;
            border-radius: 8px;
            font-size: 14px;
        }

        .result-message.success {
            background: rgba(0, 240, 255, 0.1);
            color: #00f0ff;
            border: 1px solid rgba(0, 240, 255, 0.3);
        }

        .result-message.error {
            background: rgba(255, 45, 120, 0.1);
            color: #ff2d78;
            border: 1px solid rgba(255, 45, 120, 0.3);
        }

        .file-list {
            margin-top: 20px;
        }

        .file-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px;
            background: #161b22;
            border-radius: 8px;
            margin-bottom: 10px;
            border: 1px solid #30363d;
        }

        .file-item .file-name {
            color: #c9d1d9;
            font-size: 14px;
        }

        .file-item .file-size {
            color: #8b949e;
            font-size: 12px;
        }

        .file-item .file-status {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .file-item .file-status.success {
            background: rgba(0, 240, 255, 0.1);
            color: #00f0ff;
        }

        .file-item .file-status.error {
            background: rgba(255, 45, 120, 0.1);
            color: #ff2d78;
        }

        .preview-container {
            margin-top: 20px;
            padding: 20px;
            background: #161b22;
            border-radius: 8px;
            border: 1px solid #30363d;
        }

        .preview-container img {
            max-width: 200px;
            max-height: 200px;
            border-radius: 8px;
            border: 1px solid #30363d;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group label {
            color: #8b949e;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group input[type="text"],
        .form-group select {
            padding: 12px 16px;
            background: #161b22;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #c9d1d9;
            font-family: 'Consolas', 'Monaco', monospace;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .form-group input[type="text"]:focus,
        .form-group select:focus {
            outline: none;
            border-color: #00f0ff;
            box-shadow: 0 0 15px rgba(0, 240, 255, 0.2);
        }
    </style>
</head>
<body>
    <div class="scan-line"></div>
    
    <div class="sidebar">
        <h2>CONTROL CENTER</h2>
        <ul class="sidebar-nav">
            <li><a href="${pageContext.request.contextPath}/book/admin/dashboard">CONSOLE</a></li>
            <li><a href="${pageContext.request.contextPath}/book/admin/list?page=1">BOOKS</a></li>
            <li><a href="${pageContext.request.contextPath}/user/admin/list?page=1">USERS</a></li>
            <li><a href="${pageContext.request.contextPath}/borrow/list?page=1">BORROWS</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/upload.jsp" class="active">FILE UPLOAD</a></li>
            <li><a href="${pageContext.request.contextPath}/book/export">EXPORT DATA</a></li>
            <li><a href="${pageContext.request.contextPath}/user/logout">LOGOUT</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="page-header">
            <h1>FILE UPLOAD SYSTEM</h1>
            <div style="color: #8b949e; font-size: 13px;">
                SYSTEM TIME: ${currentTime}
            </div>
        </div>

        <div class="upload-container">
            <div class="upload-section">
                <h3>[1] AVATAR UPLOAD</h3>
                <form action="${pageContext.request.contextPath}/file/upload/avatar" method="post" enctype="multipart/form-data" class="upload-form">
                    <div class="file-input-wrapper">
                        <input type="file" name="avatar" accept="image/jpeg,image/png" required>
                        <div class="upload-icon">👤</div>
                        <div class="upload-text">CLICK TO SELECT AVATAR FILE</div>
                        <div class="upload-hint">SUPPORTED: JPG, PNG | MAX SIZE: 5MB</div>
                    </div>
                    <button type="submit" class="btn btn-primary">UPLOAD AVATAR</button>
                </form>
                <c:if test="${not empty requestScope.avatarResult}">
                    <div class="result-message ${requestScope.avatarSuccess ? 'success' : 'error'}">
                        ${requestScope.avatarResult}
                    </div>
                    <c:if test="${requestScope.avatarSuccess && not empty requestScope.avatarPath}">
                        <div class="preview-container">
                            <div style="color: #8b949e; font-size: 13px; margin-bottom: 10px;">AVATAR PREVIEW:</div>
                            <img src="${pageContext.request.contextPath}${requestScope.avatarPath}" alt="Avatar Preview">
                        </div>
                    </c:if>
                </c:if>
            </div>

            <div class="upload-section">
                <h3>[2] SINGLE FILE UPLOAD</h3>
                <form action="${pageContext.request.contextPath}/file/upload" method="post" enctype="multipart/form-data" class="upload-form">
                    <div class="file-input-wrapper">
                        <input type="file" name="file" required>
                        <div class="upload-icon">📄</div>
                        <div class="upload-text">CLICK TO SELECT FILE</div>
                        <div class="upload-hint">SUPPORTED: DOC, PDF, TXT, IMAGES | MAX SIZE: 10MB</div>
                    </div>
                    <div class="form-group">
                        <label for="fileDescription">FILE DESCRIPTION:</label>
                        <input type="text" id="fileDescription" name="description" placeholder="Enter file description">
                    </div>
                    <button type="submit" class="btn btn-primary">UPLOAD FILE</button>
                </form>
                <c:if test="${not empty requestScope.singleResult}">
                    <div class="result-message ${requestScope.singleSuccess ? 'success' : 'error'}">
                        ${requestScope.singleResult}
                    </div>
                </c:if>
            </div>

            <div class="upload-section">
                <h3>[3] MULTIPLE FILE UPLOAD</h3>
                <form action="${pageContext.request.contextPath}/file/upload/multi" method="post" enctype="multipart/form-data" class="upload-form">
                    <div class="file-input-wrapper">
                        <input type="file" name="files" multiple required>
                        <div class="upload-icon">📁</div>
                        <div class="upload-text">CLICK TO SELECT MULTIPLE FILES</div>
                        <div class="upload-hint">HOLD CTRL TO SELECT MULTIPLE FILES</div>
                    </div>
                    <button type="submit" class="btn btn-primary">UPLOAD ALL FILES</button>
                </form>
                <c:if test="${not empty requestScope.multipleResults}">
                    <div class="file-list">
                        <c:forEach items="${requestScope.multipleResults}" var="result">
                            <div class="file-item">
                                <div>
                                    <div class="file-name">${result.fileName}</div>
                                    <div class="file-size">${result.fileSize}</div>
                                </div>
                                <div class="file-status ${result.success ? 'success' : 'error'}">
                                    ${result.success ? 'UPLOADED' : 'FAILED'}
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>