package com.example.library.servlet;

import com.example.library.service.BookService;
import com.example.library.service.BorrowService;
import com.example.library.service.UserService;
import com.example.library.service.impl.BookServiceImpl;
import com.example.library.service.impl.BorrowServiceImpl;
import com.example.library.service.impl.UserServiceImpl;
import com.example.library.entity.Book;
import com.example.library.entity.Borrow;
import com.example.library.entity.User;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

@WebServlet("/export/*")
public class ExportServlet extends HttpServlet {
    private final BookService bookService = new BookServiceImpl();
    private final BorrowService borrowService = new BorrowServiceImpl();
    private final UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        // 移除末尾的斜杠
        if (path != null && path.endsWith("/")) {
            path = path.substring(0, path.length() - 1);
        }
        switch (path) {
            case "/books":
                exportBooks(response);
                break;
            case "/borrows":
                exportBorrows(response);
                break;
            case "/users":
                exportUsers(response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void exportBooks(HttpServletResponse response) throws IOException {
        List<Book> books = bookService.findAll();

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("图书列表");

        Row headerRow = sheet.createRow(0);
        String[] headers = {"ID", "ISBN", "书名", "作者", "出版社", "出版日期", "分类", "价格", "库存", "描述"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
            CellStyle style = workbook.createCellStyle();
            Font font = workbook.createFont();
            font.setBold(true);
            style.setFont(font);
            cell.setCellStyle(style);
        }

        int rowNum = 1;
        for (Book book : books) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(book.getId());
            row.createCell(1).setCellValue(book.getIsbn() != null ? book.getIsbn() : "");
            row.createCell(2).setCellValue(book.getTitle() != null ? book.getTitle() : "");
            row.createCell(3).setCellValue(book.getAuthor() != null ? book.getAuthor() : "");
            row.createCell(4).setCellValue(book.getPublisher() != null ? book.getPublisher() : "");
            row.createCell(5).setCellValue(book.getPublishDate() != null ? book.getPublishDate().toString() : "");
            row.createCell(6).setCellValue(book.getCategory() != null ? book.getCategory() : "");
            row.createCell(7).setCellValue(book.getPrice() != null ? book.getPrice().toString() : "");
            row.createCell(8).setCellValue(book.getStock());
            row.createCell(9).setCellValue(book.getDescription() != null ? book.getDescription() : "");
        }

        for (int i = 0; i < headers.length; i++) {
            sheet.autoSizeColumn(i);
        }

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=\"books.xlsx\"");

        OutputStream out = response.getOutputStream();
        workbook.write(out);
        out.close();
        workbook.close();
    }

    private void exportBorrows(HttpServletResponse response) throws IOException {
        List<Borrow> borrows = borrowService.findAll();

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("借阅记录");

        Row headerRow = sheet.createRow(0);
        String[] headers = {"ID", "用户ID", "用户名", "图书ID", "书名", "借阅日期", "归还日期", "状态"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
            CellStyle style = workbook.createCellStyle();
            Font font = workbook.createFont();
            font.setBold(true);
            style.setFont(font);
            cell.setCellStyle(style);
        }

        int rowNum = 1;
        for (Borrow borrow : borrows) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(borrow.getId());
            row.createCell(1).setCellValue(borrow.getUserId());
            row.createCell(2).setCellValue(borrow.getUsername() != null ? borrow.getUsername() : "");
            row.createCell(3).setCellValue(borrow.getBookId());
            row.createCell(4).setCellValue(borrow.getBookTitle() != null ? borrow.getBookTitle() : "");
            row.createCell(5).setCellValue(borrow.getBorrowDate() != null ? borrow.getBorrowDate().toString() : "");
            row.createCell(6).setCellValue(borrow.getReturnDate() != null ? borrow.getReturnDate().toString() : "");
            row.createCell(7).setCellValue(borrow.getStatus() == 0 ? "已归还" : "借阅中");
        }

        for (int i = 0; i < headers.length; i++) {
            sheet.autoSizeColumn(i);
        }

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=\"borrows.xlsx\"");

        OutputStream out = response.getOutputStream();
        workbook.write(out);
        out.close();
        workbook.close();
    }

    private void exportUsers(HttpServletResponse response) throws IOException {
        List<User> users = userService.findAll();

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("用户列表");

        Row headerRow = sheet.createRow(0);
        String[] headers = {"ID", "用户名", "邮箱", "角色", "创建时间"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
            CellStyle style = workbook.createCellStyle();
            Font font = workbook.createFont();
            font.setBold(true);
            style.setFont(font);
            cell.setCellStyle(style);
        }

        int rowNum = 1;
        for (User user : users) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(user.getId());
            row.createCell(1).setCellValue(user.getUsername() != null ? user.getUsername() : "");
            row.createCell(2).setCellValue(user.getEmail() != null ? user.getEmail() : "");
            row.createCell(3).setCellValue(user.getRole() == 1 ? "管理员" : "普通用户");
            row.createCell(4).setCellValue(user.getCreatedAt() != null ? user.getCreatedAt().toString() : "");
        }

        for (int i = 0; i < headers.length; i++) {
            sheet.autoSizeColumn(i);
        }

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=\"users.xlsx\"");

        OutputStream out = response.getOutputStream();
        workbook.write(out);
        out.close();
        workbook.close();
    }
}