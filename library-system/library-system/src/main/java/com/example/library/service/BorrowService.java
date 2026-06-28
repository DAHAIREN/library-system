package com.example.library.service;

import com.example.library.entity.Borrow;

import java.util.List;

public interface BorrowService {
    boolean borrow(Integer userId, Integer bookId);
    boolean returnBook(Integer borrowId);
    Borrow findById(Integer id);
    List<Borrow> findAll();
    List<Borrow> findAllWithDetail();
    List<Borrow> findByUserId(Integer userId);
    List<Borrow> findByUserIdWithDetail(Integer userId);
    List<Borrow> findByStatus(Integer status);
    List<Borrow> findByPage(int page, int size);
    int count();
    int countActive();
    int countByUserId(Integer userId);
    boolean delete(Integer id);
}
