package com.example.library.servlet;

import com.example.library.service.UserService;
import com.example.library.service.impl.UserServiceImpl;
import com.example.library.entity.User;
import com.example.library.util.CSRFUtil;
import com.example.library.util.XSSUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/*")
@MultipartConfig(maxFileSize = 1024 * 1024 * 5)
public class UserServlet extends HttpServlet {
    private final UserService userService = new UserServiceImpl();
    private static final int PAGE_SIZE = 10;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        // 移除末尾的斜杠
        if (path != null && path.endsWith("/")) {
            path = path.substring(0, path.length() - 1);
        }
        switch (path) {
            case "/admin/list":
                adminListUsers(request, response);
                break;
            case "/delete":
                deleteUser(request, response);
                break;
            case "/logout":
                logout(request, response);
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
            case "/login":
                login(request, response);
                break;
            case "/register":
                register(request, response);
                break;
            case "/updateAvatar":
                updateAvatar(request, response);
                break;
            case "/updateProfile":
                updateProfile(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void login(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // CSRF Token 验证
        HttpSession session = request.getSession();
        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            request.setAttribute("error", "CSRF Token验证失败，请刷新页面重试");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // XSS 防护：去除用户名中的HTML标签
        String username = XSSUtil.stripTags(request.getParameter("username"));
        String password = request.getParameter("password");

        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            // 重新生成CSRF Token
            CSRFUtil.generateToken(session);
            if (user.getRole() == 1) {
                response.sendRedirect(request.getContextPath() + "/book/admin/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/book/list?page=1");
            }
        } else {
            request.setAttribute("error", "用户名或密码错误");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }

    private void register(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // CSRF Token 验证
        HttpSession session = request.getSession();
        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            request.setAttribute("error", "CSRF Token验证失败，请刷新页面重试");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // XSS 防护：去除用户名和邮箱中的HTML标签
        String username = XSSUtil.stripTags(request.getParameter("username"));
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = XSSUtil.stripTags(request.getParameter("email"));

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "两次输入的密码不一致");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // 表单验证
        if (username.length() < 3) {
            request.setAttribute("error", "用户名至少3个字符");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        if (password.length() < 6) {
            request.setAttribute("error", "密码至少6个字符");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            request.setAttribute("error", "邮箱格式不正确");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (userService.register(username, password, email)) {
            // 重新生成CSRF Token
            CSRFUtil.generateToken(session);
            request.setAttribute("success", "注册成功，请登录");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "用户名已存在或注册信息不完整");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    private void logout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        session.invalidate();
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }

    private void adminListUsers(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pageParam = request.getParameter("page");
        int page = pageParam != null ? Integer.parseInt(pageParam) : 1;
        if (page < 1) page = 1;

        List<User> users = userService.findByPage(page, PAGE_SIZE);
        int total = userService.count();
        int adminCount = userService.countAdmin();
        int userCount = total - adminCount;
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);

        request.setAttribute("users", users);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalUsers", total);
        request.setAttribute("adminCount", adminCount);
        request.setAttribute("userCount", userCount);
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF Token验证失败");
            return;
        }
        Integer id = Integer.parseInt(request.getParameter("id"));
        userService.delete(id);
        response.sendRedirect(request.getContextPath() + "/user/admin/list?page=1");
    }

    private void updateAvatar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            request.setAttribute("error", "CSRF Token验证失败");
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        Part part = request.getPart("avatar");
        if (part == null || part.getSize() == 0) {
            request.setAttribute("error", "请选择要上传的头像文件");
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        String fileName = getFileName(part);
        String extension = fileName.substring(fileName.lastIndexOf("."));
        if (!extension.matches("\\.(jpg|jpeg|png|gif)$")) {
            request.setAttribute("error", "只支持jpg/jpeg/png/gif格式的图片");
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        String uploadPath = getServletContext().getRealPath("/") + "uploads/avatars";
        java.io.File uploadDir = new java.io.File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String newFileName = user.getId() + extension;
        part.write(uploadPath + java.io.File.separator + newFileName);

        String avatarPath = "/uploads/avatars/" + newFileName;
        userService.updateAvatar(user.getId(), avatarPath);

        user.setAvatar(avatarPath);
        session.setAttribute("user", user);

        request.setAttribute("success", "头像更新成功");
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String csrfToken = request.getParameter("csrf_token");
        if (!CSRFUtil.validateToken(session, csrfToken)) {
            request.setAttribute("error", "CSRF Token验证失败");
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        String email = XSSUtil.stripTags(request.getParameter("email"));
        if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            request.setAttribute("error", "邮箱格式不正确");
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        user.setEmail(email);
        userService.update(user);

        session.setAttribute("user", user);

        request.setAttribute("success", "个人信息更新成功");
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}
