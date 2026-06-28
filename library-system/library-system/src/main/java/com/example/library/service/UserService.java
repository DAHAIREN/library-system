package com.example.library.service;

import com.example.library.entity.User;

import java.util.List;

public interface UserService {
    User login(String username, String password);
    boolean register(String username, String password, String email);
    User findById(Integer id);
    User findByUsername(String username);
    List<User> findAll();
    List<User> findByRole(Integer role);
    boolean update(User user);
    boolean delete(Integer id);
    boolean existsByUsername(String username);
    boolean updateAvatar(Integer userId, String avatarPath);
    List<User> findByPage(int page, int size);
    int count();
    int countAdmin();
}
