package com.example.library.dao.impl;

import com.example.library.dao.BorrowDao;
import com.example.library.entity.Borrow;
import com.example.library.entity.Book;
import com.example.library.entity.User;
import com.example.library.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BorrowDaoImpl implements BorrowDao {

    @Override
    public Borrow findById(Integer id) {
        String sql = "SELECT b.*, u.username, u.email, bk.title, bk.author FROM borrow b LEFT JOIN user u ON b.user_id=u.id LEFT JOIN book bk ON b.book_id=bk.id WHERE b.id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapRowWithJoin(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public Borrow findById(Connection conn, Integer id) {
        String sql = "SELECT b.*, u.username, u.email, bk.title, bk.author FROM borrow b LEFT JOIN user u ON b.user_id=u.id LEFT JOIN book bk ON b.book_id=bk.id WHERE b.id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapRowWithJoin(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public int insert(Borrow borrow) {
        String sql = "INSERT INTO borrow(user_id, book_id, borrow_date, status) VALUES(?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, borrow.getUserId());
            stmt.setInt(2, borrow.getBookId());
            stmt.setDate(3, new java.sql.Date(borrow.getBorrowDate().getTime()));
            stmt.setInt(4, borrow.getStatus() != null ? borrow.getStatus() : 0);
            return stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int insert(Connection conn, Borrow borrow) {
        String sql = "INSERT INTO borrow(user_id, book_id, borrow_date, status) VALUES(?,?,?,?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, borrow.getUserId());
            stmt.setInt(2, borrow.getBookId());
            stmt.setDate(3, new java.sql.Date(borrow.getBorrowDate().getTime()));
            stmt.setInt(4, borrow.getStatus() != null ? borrow.getStatus() : 0);
            return stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int update(Borrow borrow) {
        String sql = "UPDATE borrow SET user_id=?, book_id=?, borrow_date=?, return_date=?, status=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, borrow.getUserId());
            stmt.setInt(2, borrow.getBookId());
            stmt.setDate(3, new java.sql.Date(borrow.getBorrowDate().getTime()));
            stmt.setDate(4, borrow.getReturnDate() != null ? new java.sql.Date(borrow.getReturnDate().getTime()) : null);
            stmt.setInt(5, borrow.getStatus());
            stmt.setInt(6, borrow.getId());
            return stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int update(Connection conn, Borrow borrow) {
        String sql = "UPDATE borrow SET user_id=?, book_id=?, borrow_date=?, return_date=?, status=? WHERE id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, borrow.getUserId());
            stmt.setInt(2, borrow.getBookId());
            stmt.setDate(3, new java.sql.Date(borrow.getBorrowDate().getTime()));
            stmt.setDate(4, borrow.getReturnDate() != null ? new java.sql.Date(borrow.getReturnDate().getTime()) : null);
            stmt.setInt(5, borrow.getStatus());
            stmt.setInt(6, borrow.getId());
            return stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int delete(Integer id) {
        String sql = "DELETE FROM borrow WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int deleteByUserId(Integer userId) {
        String sql = "DELETE FROM borrow WHERE user_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            return stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int deleteByUserId(Connection conn, Integer userId) {
        String sql = "DELETE FROM borrow WHERE user_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            return stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public List<Borrow> findAll() {
        String sql = "SELECT b.*, u.username, u.email, bk.title, bk.author FROM borrow b LEFT JOIN user u ON b.user_id=u.id LEFT JOIN book bk ON b.book_id=bk.id ORDER BY b.borrow_date DESC";
        List<Borrow> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                list.add(mapRowWithJoin(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Borrow> findAllWithDetail() {
        return findAll();
    }

    @Override
    public List<Borrow> findByUserId(Integer userId) {
        String sql = "SELECT b.*, u.username, u.email, bk.title, bk.author FROM borrow b LEFT JOIN user u ON b.user_id=u.id LEFT JOIN book bk ON b.book_id=bk.id WHERE b.user_id=? ORDER BY b.borrow_date DESC";
        List<Borrow> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(mapRowWithJoin(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Borrow> findByUserIdWithDetail(Integer userId) {
        return findByUserId(userId);
    }

    @Override
    public List<Borrow> findByBookId(Integer bookId) {
        String sql = "SELECT b.*, u.username, u.email, bk.title, bk.author FROM borrow b LEFT JOIN user u ON b.user_id=u.id LEFT JOIN book bk ON b.book_id=bk.id WHERE b.book_id=? ORDER BY b.borrow_date DESC";
        List<Borrow> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, bookId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(mapRowWithJoin(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Borrow> findByStatus(Integer status) {
        String sql = "SELECT b.*, u.username, u.email, bk.title, bk.author FROM borrow b LEFT JOIN user u ON b.user_id=u.id LEFT JOIN book bk ON b.book_id=bk.id WHERE b.status=? ORDER BY b.borrow_date DESC";
        List<Borrow> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, status);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(mapRowWithJoin(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Borrow> findByPage(int page, int size) {
        String sql = "SELECT b.*, u.username, u.email, bk.title, bk.author FROM borrow b LEFT JOIN user u ON b.user_id=u.id LEFT JOIN book bk ON b.book_id=bk.id ORDER BY b.borrow_date DESC LIMIT ?,?";
        List<Borrow> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, (page - 1) * size);
            stmt.setInt(2, size);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(mapRowWithJoin(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public int count() {
        String sql = "SELECT COUNT(*) FROM borrow";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int countActive() {
        String sql = "SELECT COUNT(*) FROM borrow WHERE status=1";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int countByUserId(Integer userId) {
        String sql = "SELECT COUNT(*) FROM borrow WHERE user_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int countByUserIdAndStatus(Integer userId, Integer status) {
        String sql = "SELECT COUNT(*) FROM borrow WHERE user_id=? AND status=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, status);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int countByUserIdAndStatus(Connection conn, Integer userId, Integer status) {
        String sql = "SELECT COUNT(*) FROM borrow WHERE user_id=? AND status=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, status);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Borrow mapRow(ResultSet rs) throws SQLException {
        Borrow borrow = new Borrow();
        borrow.setId(rs.getInt("id"));
        borrow.setUserId(rs.getInt("user_id"));
        borrow.setBookId(rs.getInt("book_id"));
        borrow.setBorrowDate(rs.getDate("borrow_date"));
        borrow.setReturnDate(rs.getDate("return_date"));
        borrow.setStatus(rs.getInt("status"));
        return borrow;
    }

    private Borrow mapRowWithJoin(ResultSet rs) throws SQLException {
        Borrow borrow = mapRow(rs);
        // 直接设置关联字段（用于JSP EL表达式）
        borrow.setUsername(rs.getString("username"));
        borrow.setEmail(rs.getString("email"));
        borrow.setBookTitle(rs.getString("title"));
        borrow.setBookAuthor(rs.getString("author"));

        User user = new User();
        user.setId(rs.getInt("user_id"));
        user.setUsername(rs.getString("username"));
        user.setEmail(rs.getString("email"));
        borrow.setUser(user);

        Book book = new Book();
        book.setId(rs.getInt("book_id"));
        book.setTitle(rs.getString("title"));
        book.setAuthor(rs.getString("author"));
        borrow.setBook(book);
        return borrow;
    }
}
