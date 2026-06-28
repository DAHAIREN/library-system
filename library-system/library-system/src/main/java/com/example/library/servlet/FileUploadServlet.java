package com.example.library.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/file/*")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class FileUploadServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        // 移除末尾的斜杠
        if (path != null && path.endsWith("/")) {
            path = path.substring(0, path.length() - 1);
        }
        if (path.equals("/download")) {
            downloadFile(request, response);
        } else {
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
            case "/upload":
                uploadSingleFile(request, response);
                break;
            case "/upload/multi":
                uploadMultiFiles(request, response);
                break;
            case "/upload/avatar":
                uploadAvatar(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void uploadSingleFile(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        Part part = request.getPart("file");
        String fileName = getFileName(part);
        String extension = fileName.substring(fileName.lastIndexOf("."));
        String newFileName = UUID.randomUUID().toString() + extension;

        part.write(uploadPath + File.separator + newFileName);

        response.setContentType("application/json");
        response.getWriter().write("{\"success\":true,\"fileName\":\"" + newFileName + "\",\"originalName\":\"" + fileName + "\"}");
    }

    private void uploadMultiFiles(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        StringBuilder result = new StringBuilder("[");
        boolean first = true;
        for (Part part : request.getParts()) {
            if (part.getName().equals("files")) {
                String fileName = getFileName(part);
                String extension = fileName.substring(fileName.lastIndexOf("."));
                String newFileName = UUID.randomUUID().toString() + extension;

                part.write(uploadPath + File.separator + newFileName);

                if (!first) result.append(",");
                result.append("{\"fileName\":\"").append(newFileName).append("\",\"originalName\":\"").append(fileName).append("\"}");
                first = false;
            }
        }
        result.append("]");

        response.setContentType("application/json");
        response.getWriter().write("{\"success\":true,\"files\":" + result + "}");
    }

    private void uploadAvatar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR + "/avatars";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        Part part = request.getPart("avatar");
        String fileName = getFileName(part);
        String extension = fileName.substring(fileName.lastIndexOf("."));

        String userId = request.getParameter("userId");
        String newFileName = (userId != null ? userId : UUID.randomUUID().toString()) + extension;

        part.write(uploadPath + File.separator + newFileName);

        response.setContentType("application/json");
        response.getWriter().write("{\"success\":true,\"fileName\":\"" + newFileName + "\",\"url\":\"/uploads/avatars/" + newFileName + "\"}");
    }

    private void downloadFile(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String fileName = request.getParameter("fileName");
        String filePath = getServletContext().getRealPath("/") + UPLOAD_DIR + File.separator + fileName;
        File file = new File(filePath);

        if (!file.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        response.setContentType(getServletContext().getMimeType(file.getName()));
        response.setContentLength((int) file.length());
        response.setHeader("Content-Disposition", "attachment; filename=\"" + new String(file.getName().getBytes("UTF-8"), "ISO-8859-1") + "\"");

        java.io.FileInputStream in = new java.io.FileInputStream(file);
        java.io.OutputStream out = response.getOutputStream();
        byte[] buffer = new byte[4096];
        int bytesRead;
        while ((bytesRead = in.read(buffer)) != -1) {
            out.write(buffer, 0, bytesRead);
        }
        in.close();
        out.close();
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