package com.example.library.service.impl;

import com.example.library.dao.BookDao;
import com.example.library.dao.impl.BookDaoImpl;
import com.example.library.entity.Book;
import com.example.library.service.BookService;

import java.util.List;

public class BookServiceImpl implements BookService {
    private final BookDao bookDao = new BookDaoImpl();

    @Override
    public Book findById(Integer id) {
        return bookDao.findById(id);
    }

    @Override
    public Book findByIsbn(String isbn) {
        return bookDao.findByIsbn(isbn);
    }

    @Override
    public boolean add(Book book) {
        if (book.getStock() == null) {
            book.setStock(0);
        }
        return bookDao.insert(book) > 0;
    }

    @Override
    public boolean update(Book book) {
        return bookDao.update(book) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return bookDao.delete(id) > 0;
    }

    @Override
    public List<Book> findAll() {
        return bookDao.findAll();
    }

    @Override
    public List<Book> findByTitle(String title) {
        return bookDao.findByTitle(title);
    }

    @Override
    public List<Book> findByCategory(String category) {
        return bookDao.findByCategory(category);
    }

    @Override
    public List<Book> search(String keyword) {
        return bookDao.search(keyword);
    }

    @Override
    public List<Book> findByPage(int page, int size) {
        return bookDao.findByPage(page, size);
    }

    @Override
    public List<Book> findByPage(int page, int size, String sortField, String sortOrder) {
        return bookDao.findByPage(page, size, sortField, sortOrder);
    }

    @Override
    public List<Book> searchByPage(String keyword, int page, int size) {
        return bookDao.searchByPage(keyword, page, size);
    }

    @Override
    public List<Book> searchByPage(String keyword, int page, int size, String sortField, String sortOrder) {
        return bookDao.searchByPage(keyword, page, size, sortField, sortOrder);
    }

    @Override
    public int count() {
        return bookDao.count();
    }

    @Override
    public int countByKeyword(String keyword) {
        return bookDao.countByKeyword(keyword);
    }

    @Override
    public boolean updateStock(Integer bookId, int delta) {
        return bookDao.updateStock(bookId, delta) > 0;
    }

    @Override
    public int countAvailable() {
        return bookDao.countAvailable();
    }

    @Override
    public List<String> getCategories() {
        return bookDao.getCategories();
    }
}
