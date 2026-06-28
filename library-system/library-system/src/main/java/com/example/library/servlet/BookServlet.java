package com.example.library.servlet;

import com.example.library.service.BookService;
import com.example.library.service.UserService;
import com.example.library.service.BorrowService;
import com.example.library.service.impl.BookServiceImpl;
import com.example.library.service.impl.UserServiceImpl;
import com.example.library.service.impl.BorrowServiceImpl;
import com.example.library.entity.Book;
import com.example.library.util.XSSUtil;
import com.example.library.util.CSRFUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/book/*")
public class BookServlet extends HttpServlet {
    private final BookService bookService = new BookServiceImpl();
    private final UserService userService = new UserServiceImpl();
    private final BorrowService borrowService = new BorrowServiceImpl();
    private static final int PAGE_SIZE = 10;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        // 移除末尾的斜杠
        if (path != null && path.endsWith("/")) {
            path = path.substring(0, path.length() - 1);
        }
        switch (path) {
            case "/list":
                listBooks(request, response);
                break;
            case "/admin/list":
                adminListBooks(request, response);
                break;
            case "/admin/dashboard":
                adminDashboard(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteBook(request, response);
                break;
            case "/search":
                searchBooks(request, response);
                break;
            case "/ajax/list":
                ajaxListBooks(request, response);
                break;
            case "/ajax/search":
                ajaxSearchBooks(request, response);
                break;
            case "/ajax/sort":
                ajaxSortBooks(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        // 移除末尾的斜杠
        if (path != null && path.endsWith("/")) {
            path = path.substring(0, path.length() - 1);
        }
        switch (path) {
            case "/add":
                addBook(request, response);
                break;
            case "/edit":
                updateBook(request, response);
                break;
            case "/ajax/borrow":
                ajaxBorrowBook(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // Ajax 获取图书列表（JSON格式）
    private void ajaxListBooks(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pageParam = request.getParameter("page");
        int page = pageParam != null ? Integer.parseInt(pageParam) : 1;
        if (page < 1) page = 1;

        List<Book> books = bookService.findByPage(page, PAGE_SIZE);
        int total = bookService.count();
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.write(toJson(books, page, totalPages, total));
        out.close();
    }

    // Ajax 搜索图书（JSON格式）
    private void ajaxSearchBooks(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String keyword = XSSUtil.stripTags(request.getParameter("keyword"));
        List<Book> books = bookService.search(keyword);

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.write(toJson(books, 1, 1, books.size()));
        out.close();
    }

    // Ajax 排序图书（JSON格式）
    private void ajaxSortBooks(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String sortField = request.getParameter("field");
        String sortOrder = request.getParameter("order"); // asc or desc
        int page = 1;

        List<Book> books = bookService.findByPage(page, PAGE_SIZE);
        int total = bookService.count();
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.write(toJsonWithSort(books, page, totalPages, total, sortField, sortOrder));
        out.close();
    }

    // Ajax 借阅图书
    private void ajaxBorrowBook(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        com.example.library.entity.User user = (com.example.library.entity.User) session.getAttribute("user");
        
        // CSRF Token 验证
        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write("{\"success\":false,\"message\":\"CSRF Token验证失败\"}");
            return;
        }

        Integer bookId = Integer.parseInt(request.getParameter("bookId"));
        // 这里调用借阅服务...
        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write("{\"success\":true,\"message\":\"借阅成功\"}");
    }

    // 将图书列表转换为JSON
    private String toJson(List<Book> books, int page, int totalPages, int total) {
        StringBuilder sb = new StringBuilder();
        sb.append("{\"success\":true,\"data\":{");
        sb.append("\"page\":").append(page).append(",");
        sb.append("\"totalPages\":").append(totalPages).append(",");
        sb.append("\"total\":").append(total).append(",");
        sb.append("\"books\":[");
        for (int i = 0; i < books.size(); i++) {
            Book b = books.get(i);
            sb.append("{\"id\":").append(b.getId()).append(",");
            sb.append("\"isbn\":\"").append(escapeJson(b.getIsbn())).append("\",");
            sb.append("\"title\":\"").append(escapeJson(XSSUtil.escape(b.getTitle()))).append("\",");
            sb.append("\"author\":\"").append(escapeJson(XSSUtil.escape(b.getAuthor()))).append("\",");
            sb.append("\"price\":").append(b.getPrice() != null ? b.getPrice() : 0).append(",");
            sb.append("\"stock\":").append(b.getStock()).append(",");
            sb.append("\"category\":\"").append(escapeJson(XSSUtil.escape(b.getCategory()))).append("\"}");
            if (i < books.size() - 1) sb.append(",");
        }
        sb.append("]}}}");
        return sb.toString();
    }

    // 带排序信息的JSON
    private String toJsonWithSort(List<Book> books, int page, int totalPages, int total, String field, String order) {
        StringBuilder sb = new StringBuilder();
        sb.append("{\"success\":true,\"data\":{");
        sb.append("\"page\":").append(page).append(",");
        sb.append("\"totalPages\":").append(totalPages).append(",");
        sb.append("\"total\":").append(total).append(",");
        sb.append("\"sortField\":\"").append(field).append("\",");
        sb.append("\"sortOrder\":\"").append(order).append("\",");
        sb.append("\"books\":[");
        for (int i = 0; i < books.size(); i++) {
            Book b = books.get(i);
            sb.append("{\"id\":").append(b.getId()).append(",");
            sb.append("\"isbn\":\"").append(escapeJson(b.getIsbn())).append("\",");
            sb.append("\"title\":\"").append(escapeJson(XSSUtil.escape(b.getTitle()))).append("\",");
            sb.append("\"author\":\"").append(escapeJson(XSSUtil.escape(b.getAuthor()))).append("\",");
            sb.append("\"price\":").append(b.getPrice() != null ? b.getPrice() : 0).append(",");
            sb.append("\"stock\":").append(b.getStock()).append(",");
            sb.append("\"category\":\"").append(escapeJson(XSSUtil.escape(b.getCategory()))).append("\"}");
            if (i < books.size() - 1) sb.append(",");
        }
        sb.append("]}}}");
        return sb.toString();
    }

    // JSON字符串转义
    private String escapeJson(String str) {
        if (str == null) return "";
        return str.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r");
    }

    private void listBooks(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pageParam = request.getParameter("page");
        int page = pageParam != null ? Integer.parseInt(pageParam) : 1;
        if (page < 1) page = 1;

        String sortField = request.getParameter("sort");
        String sortOrder = request.getParameter("order");
        if (sortField == null || sortField.isEmpty()) {
            sortField = "created_at";
        }
        if (sortOrder == null || sortOrder.isEmpty()) {
            sortOrder = "DESC";
        }

        List<Book> books = bookService.findByPage(page, PAGE_SIZE, sortField, sortOrder);
        int total = bookService.count();
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);

        request.setAttribute("books", books);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("sortField", sortField);
        request.setAttribute("sortOrder", sortOrder);
        request.getRequestDispatcher("/book_list.jsp").forward(request, response);
    }

    private void adminListBooks(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pageParam = request.getParameter("page");
        int page = pageParam != null ? Integer.parseInt(pageParam) : 1;
        if (page < 1) page = 1;

        List<Book> books = bookService.findByPage(page, PAGE_SIZE);
        int total = bookService.count();
        int available = bookService.countAvailable();
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);
        List<String> categories = bookService.getCategories();

        request.setAttribute("books", books);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalBooks", total);
        request.setAttribute("availableBooks", available);
        request.setAttribute("categories", categories != null ? categories.size() : 0);
        request.getRequestDispatcher("/admin/book.jsp").forward(request, response);
    }

    private void adminDashboard(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int bookCount = bookService.count();
        int userCount = userService.count();
        int borrowCount = borrowService.countActive();
        int returnCount = borrowService.count() - borrowCount;

        request.setAttribute("bookCount", bookCount);
        request.setAttribute("userCount", userCount);
        request.setAttribute("borrowCount", borrowCount);
        request.setAttribute("returnCount", returnCount);

        request.getRequestDispatcher("/admin/index.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/admin/book_add.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Integer id = Integer.parseInt(request.getParameter("id"));
        Book book = bookService.findById(id);
        request.setAttribute("book", book);
        request.getRequestDispatcher("/admin/book_edit.jsp").forward(request, response);
    }

    private void addBook(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // CSRF Token 验证
        HttpSession session = request.getSession();
        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            response.sendRedirect(request.getContextPath() + "/book/list?page=1");
            return;
        }

        Book book = new Book();
        book.setIsbn(XSSUtil.stripTags(request.getParameter("isbn")));
        book.setTitle(XSSUtil.stripTags(request.getParameter("title")));
        book.setAuthor(XSSUtil.stripTags(request.getParameter("author")));
        book.setPublisher(XSSUtil.stripTags(request.getParameter("publisher")));
        book.setPublishDate(parseDate(request.getParameter("publishDate")));
        book.setCategory(XSSUtil.stripTags(request.getParameter("category")));
        book.setPrice(new BigDecimal(request.getParameter("price")));
        book.setStock(Integer.parseInt(request.getParameter("stock")));
        book.setDescription(XSSUtil.stripTags(request.getParameter("description")));

        bookService.add(book);
        response.sendRedirect(request.getContextPath() + "/book/list?page=1");
    }

    private void updateBook(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // CSRF Token 验证
        HttpSession session = request.getSession();
        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            response.sendRedirect(request.getContextPath() + "/book/list?page=1");
            return;
        }

        Book book = new Book();
        book.setId(Integer.parseInt(request.getParameter("id")));
        book.setIsbn(XSSUtil.stripTags(request.getParameter("isbn")));
        book.setTitle(XSSUtil.stripTags(request.getParameter("title")));
        book.setAuthor(XSSUtil.stripTags(request.getParameter("author")));
        book.setPublisher(XSSUtil.stripTags(request.getParameter("publisher")));
        book.setPublishDate(parseDate(request.getParameter("publishDate")));
        book.setCategory(XSSUtil.stripTags(request.getParameter("category")));
        book.setPrice(new BigDecimal(request.getParameter("price")));
        book.setStock(Integer.parseInt(request.getParameter("stock")));
        book.setDescription(XSSUtil.stripTags(request.getParameter("description")));

        bookService.update(book);
        response.sendRedirect(request.getContextPath() + "/book/list?page=1");
    }

    private void deleteBook(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Integer id = Integer.parseInt(request.getParameter("id"));
        bookService.delete(id);
        response.sendRedirect(request.getContextPath() + "/book/list?page=1");
    }

    private void searchBooks(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Book> books = bookService.search(keyword);
        
        request.setAttribute("books", books);
        request.setAttribute("currentPage", 1);
        request.setAttribute("totalPages", 1);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/book_list.jsp").forward(request, response);
    }

    private Date parseDate(String dateStr) {
        if (dateStr == null || dateStr.trim().isEmpty()) {
            return null;
        }
        try {
            return new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);
        } catch (ParseException e) {
            return null;
        }
    }
}
