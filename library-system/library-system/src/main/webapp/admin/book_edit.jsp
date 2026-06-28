<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EDIT BOOK - CONTROL CENTER</title>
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
            top: 0;
            left: 0;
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
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .record-id {
            background: rgba(0, 212, 255, 0.1);
            border: 1px solid rgba(0, 212, 255, 0.3);
            padding: 8px 15px;
            border-radius: 6px;
            font-size: 11px;
            letter-spacing: 2px;
            color: #a855f7;
            font-family: 'Consolas', monospace;
        }

        .form-container {
            padding: 40px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            margin-bottom: 24px;
        }

        .form-group {
            position: relative;
        }

        .form-group.full-width {
            grid-column: span 2;
        }

        .form-group label {
            display: block;
            color: #8b949e;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
            position: relative;
        }

        .form-group label::after {
            content: '*';
            color: #f85149;
            margin-left: 4px;
        }

        .form-group label.optional::after {
            content: '';
        }

        .form-control {
            width: 100%;
            padding: 14px 18px;
            background: #0d1117;
            border: 1px solid #30363d;
            border-radius: 8px;
            color: #e6edf3;
            font-family: 'Consolas', monospace;
            font-size: 14px;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            border-color: #a855f7;
            box-shadow: 0 0 20px rgba(0, 212, 255, 0.2), inset 0 0 20px rgba(0, 212, 255, 0.05);
        }

        .form-control::placeholder {
            color: #484f58;
            letter-spacing: 2px;
        }

        .input-hint {
            color: #484f58;
            font-size: 10px;
            letter-spacing: 1px;
            margin-top: 6px;
            display: block;
        }

        .error-msg {
            color: #f85149;
            font-size: 11px;
            letter-spacing: 1px;
            margin-top: 8px;
            display: block;
            min-height: 16px;
        }

        .btn-group {
            display: flex;
            gap: 16px;
            margin-top: 35px;
            padding-top: 25px;
            border-top: 1px solid #21262d;
        }

        .btn {
            padding: 14px 30px;
            font-family: 'Consolas', monospace;
            font-size: 13px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 3px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 180px;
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

        .btn-secondary {
            background: transparent;
            border-color: #30363d;
            color: #8b949e;
        }

        .btn-secondary:hover {
            border-color: #a855f7;
            color: #a855f7;
            box-shadow: 0 0 20px rgba(0, 212, 255, 0.2);
        }

        .btn-danger {
            background: rgba(248, 81, 73, 0.1);
            border-color: #f85149;
            color: #f85149;
        }

        .btn-danger:hover {
            background: rgba(248, 81, 73, 0.2);
            box-shadow: 0 0 30px rgba(248, 81, 73, 0.3);
            text-shadow: 0 0 20px #f85149;
            transform: translateY(-2px);
        }

        .alert-success {
            background: rgba(0, 240, 255, 0.1);
            border-left: 3px solid #00f0ff;
            padding: 16px;
            color: #00f0ff;
            font-size: 12px;
            margin-bottom: 25px;
            border-radius: 0 8px 8px 0;
            letter-spacing: 1px;
            text-transform: uppercase;
            animation: fade-in 0.5s ease;
        }

        @keyframes fade-in {
            from { opacity: 0; transform: translateX(-20px); }
            to { opacity: 1; transform: translateX(0); }
        }

        .alert-success::before {
            content: '[+] SUCCESS: ';
            font-weight: bold;
        }

        .form-status {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px 15px;
            background: #161b22;
            border-radius: 8px;
            margin-bottom: 25px;
            border: 1px solid #21262d;
        }

        .form-status .status-icon {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: rgba(0, 212, 255, 0.2);
            border: 2px solid #a855f7;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .form-status .status-icon::after {
            content: '✎';
            color: #a855f7;
            font-size: 10px;
        }

        .form-status span {
            color: #8b949e;
            font-size: 11px;
            letter-spacing: 1px;
            text-transform: uppercase;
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

        .delete-warning {
            background: rgba(248, 81, 73, 0.05);
            border: 1px solid rgba(248, 81, 73, 0.2);
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 20px;
            color: #f85149;
            font-size: 11px;
            letter-spacing: 1px;
            line-height: 1.6;
        }

        .delete-warning::before {
            content: '[!] WARNING: ';
            font-weight: bold;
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
            <li><a href="${pageContext.request.contextPath}/user/admin/list?page=1">👤 USERS</a></li>
            <li><a href="${pageContext.request.contextPath}/borrow/list?page=1">🔄 BORROWS</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/book_add.jsp">+ NEW ENTRY</a></li>
        </ul>
        <div class="sidebar-footer">
            <p>SYSTEM v2.0</p>
            <p>AES-256 ENCRYPTED</p>
        </div>
    </div>

    <div class="main-content">
        <div class="page-header">
            <h1>EDIT BOOK RECORD</h1>
            <p>Modify existing book information</p>
        </div>

        <div class="card form-container">
            <div class="hud-corner tl"></div>
            <div class="hud-corner tr"></div>
            <div class="hud-corner bl"></div>
            <div class="hud-corner br"></div>

            <div class="card-header">
                <span>Data Modification Terminal</span>
                <span class="record-id">RECORD ID: <c:out value="${book.id}"/></span>
            </div>

            <c:if test="${not empty success}">
                <div class="alert-success">${success}</div>
            </c:if>

            <div class="form-status">
                <div class="status-icon"></div>
                <span>EDIT MODE ACTIVE</span>
            </div>

            <form action="${pageContext.request.contextPath}/book/update" method="post" onsubmit="return validateForm()">
                <input type="hidden" name="csrf_token" value="${sessionScope.csrf_token}">
                <input type="hidden" name="id" value="<c:out value='${book.id}'/>">

                <div class="form-row">
                    <div class="form-group">
                        <label>ISBN</label>
                        <input type="text" name="isbn" id="isbn" class="form-control" required value="<c:out value='${book.isbn}'/>">
                        <div class="input-hint">10-13 digit ISBN number</div>
                        <span class="error-msg" id="isbnError"></span>
                    </div>
                    <div class="form-group">
                        <label>Category</label>
                        <input type="text" name="category" id="category" class="form-control" required value="<c:out value='${book.category}'/>">
                        <div class="input-hint">e.g., Science Fiction, Mystery</div>
                        <span class="error-msg" id="categoryError"></span>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Title</label>
                        <input type="text" name="title" id="title" class="form-control" required value="<c:out value='${book.title}'/>">
                        <div class="input-hint">Full book title</div>
                        <span class="error-msg" id="titleError"></span>
                    </div>
                    <div class="form-group">
                        <label>Author</label>
                        <input type="text" name="author" id="author" class="form-control" required value="<c:out value='${book.author}'/>">
                        <div class="input-hint">Author's full name</div>
                        <span class="error-msg" id="authorError"></span>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Publisher</label>
                        <input type="text" name="publisher" id="publisher" class="form-control" required value="<c:out value='${book.publisher}'/>">
                        <div class="input-hint">Publishing company name</div>
                        <span class="error-msg" id="publisherError"></span>
                    </div>
                    <div class="form-group">
                        <label>Price</label>
                        <input type="number" name="price" id="price" class="form-control" required value="<c:out value='${book.price}'/>" step="0.01" min="0">
                        <div class="input-hint">Numeric value only</div>
                        <span class="error-msg" id="priceError"></span>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Publish Date</label>
                        <input type="date" name="publishDate" id="publishDate" class="form-control" required value="<c:out value='${book.publishDate}'/>">
                        <div class="input-hint">YYYY-MM-DD format</div>
                        <span class="error-msg" id="publishDateError"></span>
                    </div>
                    <div class="form-group">
                        <label>Stock</label>
                        <input type="number" name="stock" id="stock" class="form-control" required value="<c:out value='${book.stock}'/>" min="0">
                        <div class="input-hint">Available copies</div>
                        <span class="error-msg" id="stockError"></span>
                    </div>
                </div>

                <div class="form-group full-width">
                    <label class="optional">Description</label>
                    <textarea name="description" id="description" class="form-control" rows="4"><c:out value='${book.description}'/></textarea>
                    <div class="input-hint">Brief book description</div>
                    <span class="error-msg" id="descriptionError"></span>
                </div>

                <div class="btn-group">
                    <button type="submit" class="btn btn-success">SAVE_CHANGES</button>
                    <a href="${pageContext.request.contextPath}/book/list?page=1" class="btn btn-secondary">CANCEL</a>
                </div>
            </form>

            <div class="delete-warning">
                To delete this record, go to the book list page and use the delete function. 
                Deletion is permanent and cannot be undone. All related borrow records will be affected.
            </div>
        </div>
    </div>

    <script>
        function validateForm() {
            let isValid = true;
            const isbn = document.getElementById('isbn').value;
            const title = document.getElementById('title').value;
            const author = document.getElementById('author').value;
            const publisher = document.getElementById('publisher').value;
            const price = document.getElementById('price').value;
            const stock = document.getElementById('stock').value;

            document.getElementById('isbnError').textContent = '';
            document.getElementById('titleError').textContent = '';
            document.getElementById('authorError').textContent = '';
            document.getElementById('publisherError').textContent = '';
            document.getElementById('priceError').textContent = '';
            document.getElementById('stockError').textContent = '';

            if (!/^\d{10,13}$/.test(isbn)) {
                document.getElementById('isbnError').textContent = '[!] Invalid ISBN format';
                isValid = false;
            }
            if (title.length < 2 || title.length > 200) {
                document.getElementById('titleError').textContent = '[!] Title must be 2-200 characters';
                isValid = false;
            }
            if (author.length < 2 || author.length > 100) {
                document.getElementById('authorError').textContent = '[!] Author must be 2-100 characters';
                isValid = false;
            }
            if (publisher.length < 2 || publisher.length > 100) {
                document.getElementById('publisherError').textContent = '[!] Publisher must be 2-100 characters';
                isValid = false;
            }
            if (price <= 0 || price > 99999) {
                document.getElementById('priceError').textContent = '[!] Price must be > 0';
                isValid = false;
            }
            if (stock < 0 || stock > 9999) {
                document.getElementById('stockError').textContent = '[!] Invalid stock value';
                isValid = false;
            }

            return isValid;
        }
    </script>
</body>
</html>