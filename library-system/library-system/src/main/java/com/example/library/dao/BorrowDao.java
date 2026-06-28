package com.example.library.dao;

import com.example.library.entity.Borrow;

import java.sql.Connection;
import java.util.List;

public interface BorrowDao {
    Borrow findById(Integer id);
    Borrow findById(Connection conn, Integer id);
    int insert(Borrow borrow);
    int insert(Connection conn, Borrow borrow);
    int update(Borrow borrow);
    int update(Connection conn, Borrow borrow);
    int delete(Integer id);
    int deleteByUserId(Integer userId);
    int deleteByUserId(Connection conn, Integer userId);
    List<Borrow> findAll();
    List<Borrow> findAllWithDetail();
    List<Borrow> findByUserId(Integer userId);
    List<Borrow> findByUserIdWithDetail(Integer userId);
    List<Borrow> findByBookId(Integer bookId);
    List<Borrow> findByStatus(Integer status);
    List<Borrow> findByPage(int page, int size);
    int count();
    int countActive();
    int countByUserId(Integer userId);
    int countByUserIdAndStatus(Integer userId, Integer status);
    int countByUserIdAndStatus(Connection conn, Integer userId, Integer status);
}
