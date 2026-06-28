package com.example.library.dao;

import com.example.library.entity.Book;

import java.sql.Connection;
import java.util.List;

public interface BookDao {
    Book findById(Integer id);
    Book findById(Connection conn, Integer id);
    Book findByIsbn(String isbn);
    int insert(Book book);
    int update(Book book);
    int delete(Integer id);
    List<Book> findAll();
    List<Book> findByTitle(String title);
    List<Book> findByCategory(String category);
    List<Book> search(String keyword);
    List<Book> findByPage(int page, int size);
    List<Book> findByPage(int page, int size, String sortField, String sortOrder);
    List<Book> searchByPage(String keyword, int page, int size);
    List<Book> searchByPage(String keyword, int page, int size, String sortField, String sortOrder);
    int count();
    int countByKeyword(String keyword);
    int updateStock(Integer bookId, int delta);
    int updateStock(Connection conn, Integer bookId, int delta);
    int countAvailable();
    List<String> getCategories();
}
