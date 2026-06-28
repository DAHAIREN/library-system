package com.example.library.servlet;

import com.example.library.service.BorrowService;
import com.example.library.service.BookService;
import com.example.library.service.impl.BorrowServiceImpl;
import com.example.library.service.impl.BookServiceImpl;
import com.example.library.entity.Borrow;
import com.example.library.entity.Book;
import com.example.library.entity.User;
import com.example.library.util.CSRFUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/borrow/*")
public class BorrowServlet extends HttpServlet {
    private final BorrowService borrowService = new BorrowServiceImpl();
    private final BookService bookService = new BookServiceImpl();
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
                listBorrows(request, response);
                break;
            case "/my":
                myBorrows(request, response);
                break;
            case "/return":
                returnBook(request, response);
                break;
            case "/borrow":
                showBorrowForm(request, response);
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
            case "/borrow":
                borrowBook(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listBorrows(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pageParam = request.getParameter("page");
        int page = pageParam != null ? Integer.parseInt(pageParam) : 1;
        if (page < 1) page = 1;

        List<Borrow> borrows = borrowService.findByPage(page, PAGE_SIZE);
        int total = borrowService.count();
        int active = borrowService.countActive();
        int returned = total - active;
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);

        request.setAttribute("borrows", borrows);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalBorrows", total);
        request.setAttribute("activeBorrows", active);
        request.setAttribute("returnedBorrows", returned);
        request.getRequestDispatcher("/admin/borrows.jsp").forward(request, response);
    }

    private void myBorrows(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        List<Borrow> borrows = borrowService.findByUserIdWithDetail(user.getId());
        request.setAttribute("borrows", borrows);
        
        int totalCount = borrows.size();
        int borrowCount = 0;
        int returnCount = 0;
        for (Borrow borrow : borrows) {
            if (borrow.getStatus() != null && borrow.getStatus() == 1) {
                borrowCount++;
            } else {
                returnCount++;
            }
        }
        request.setAttribute("totalCount", totalCount);
        request.setAttribute("borrowCount", borrowCount);
        request.setAttribute("returnCount", returnCount);
        
        request.getRequestDispatcher("/borrow/my.jsp").forward(request, response);
    }

    private void showBorrowForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Integer bookId = Integer.parseInt(request.getParameter("bookId"));
        Book book = bookService.findById(bookId);
        request.setAttribute("book", book);
        request.setAttribute("bookId", bookId);
        request.getRequestDispatcher("/borrow/borrow.jsp").forward(request, response);
    }

    private void borrowBook(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        // CSRF Token 验证
        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            response.sendRedirect(request.getContextPath() + "/book/list?page=1");
            return;
        }

        Integer bookId = Integer.parseInt(request.getParameter("bookId"));
        borrowService.borrow(user.getId(), bookId);
        response.sendRedirect(request.getContextPath() + "/borrow/my");
    }

    private void returnBook(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Integer borrowId = Integer.parseInt(request.getParameter("id"));
        borrowService.returnBook(borrowId);
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user != null && user.getRole() == 1) {
            response.sendRedirect(request.getContextPath() + "/borrow/list");
        } else {
            response.sendRedirect(request.getContextPath() + "/borrow/my");
        }
    }
}
