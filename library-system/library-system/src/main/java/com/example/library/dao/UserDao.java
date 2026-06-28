package com.example.library.dao;

import com.example.library.entity.User;

import java.sql.Connection;
import java.util.List;

public interface UserDao {
    User findByUsername(String username);
    User findById(Integer id);
    User findById(Connection conn, Integer id);
    int insert(User user);
    int update(User user);
    int delete(Integer id);
    int delete(Connection conn, Integer id);
    List<User> findAll();
    List<User> findByRole(Integer role);
    boolean existsByUsername(String username);
    int updateAvatar(Integer userId, String avatarPath);
    List<User> findByPage(int page, int size);
    int count();
    int countAdmin();
}
