package com.example.library.service.impl;

import com.example.library.dao.UserDao;
import com.example.library.dao.BorrowDao;
import com.example.library.dao.impl.UserDaoImpl;
import com.example.library.dao.impl.BorrowDaoImpl;
import com.example.library.entity.User;
import com.example.library.service.UserService;
import com.example.library.util.DBUtil;
import com.example.library.util.MD5Util;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

public class UserServiceImpl implements UserService {
    private final UserDao userDao = new UserDaoImpl();
    private final BorrowDao borrowDao = new BorrowDaoImpl();

    @Override
    public User login(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && MD5Util.verify(password, user.getPassword())) {
            return user;
        }
        return null;
    }

    @Override
    public boolean register(String username, String password, String email) {
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            email == null || email.trim().isEmpty()) {
            return false;
        }
        if (userDao.existsByUsername(username)) {
            return false;
        }
        User user = new User();
        user.setUsername(username);
        user.setPassword(MD5Util.encode(password));
        user.setEmail(email);
        user.setRole(0);
        return userDao.insert(user) > 0;
    }

    @Override
    public User findById(Integer id) {
        return userDao.findById(id);
    }

    @Override
    public User findByUsername(String username) {
        return userDao.findByUsername(username);
    }

    @Override
    public List<User> findAll() {
        return userDao.findAll();
    }

    @Override
    public List<User> findByRole(Integer role) {
        return userDao.findByRole(role);
    }

    @Override
    public boolean update(User user) {
        if (user.getPassword() != null && !user.getPassword().isEmpty()) {
            user.setPassword(MD5Util.encode(user.getPassword()));
        }
        return userDao.update(user) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);
            borrowDao.deleteByUserId(conn, id);
            userDao.delete(conn, id);
            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn);
        }
    }

    @Override
    public boolean existsByUsername(String username) {
        return userDao.existsByUsername(username);
    }

    @Override
    public boolean updateAvatar(Integer userId, String avatarPath) {
        return userDao.updateAvatar(userId, avatarPath) > 0;
    }

    @Override
    public List<User> findByPage(int page, int size) {
        return userDao.findByPage(page, size);
    }

    @Override
    public int count() {
        return userDao.count();
    }

    @Override
    public int countAdmin() {
        return userDao.countAdmin();
    }
}
