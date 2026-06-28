package com.example.library.service;

import com.example.library.entity.Book;

import java.util.List;

public interface BookService {
    Book findById(Integer id);
    Book findByIsbn(String isbn);
    boolean add(Book book);
    boolean update(Book book);
    boolean delete(Integer id);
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
    boolean updateStock(Integer bookId, int delta);
    int countAvailable();
    List<String> getCategories();
}
