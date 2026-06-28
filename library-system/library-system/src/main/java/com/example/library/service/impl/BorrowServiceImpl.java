package com.example.library.service.impl;

import com.example.library.dao.BorrowDao;
import com.example.library.dao.BookDao;
import com.example.library.dao.impl.BorrowDaoImpl;
import com.example.library.dao.impl.BookDaoImpl;
import com.example.library.entity.Borrow;
import com.example.library.entity.Book;
import com.example.library.service.BorrowService;
import com.example.library.util.DBUtil;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

public class BorrowServiceImpl implements BorrowService {
    private final BorrowDao borrowDao = new BorrowDaoImpl();
    private final BookDao bookDao = new BookDaoImpl();

    public static final int STATUS_BORROWED = 1;  // 借阅中（与数据库默认值和JSP显示逻辑一致）
    public static final int STATUS_RETURNED = 0;  // 已归还

    @Override
    public boolean borrow(Integer userId, Integer bookId) {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            Book book = bookDao.findById(conn, bookId);
            if (book == null || book.getStock() <= 0) {
                return false;
            }

            int borrowingCount = borrowDao.countByUserIdAndStatus(conn, userId, STATUS_BORROWED);
            if (borrowingCount > 3) {
                return false;
            }

            Borrow borrow = new Borrow();
            borrow.setUserId(userId);
            borrow.setBookId(bookId);
            borrow.setBorrowDate(new Date());
            borrow.setStatus(STATUS_BORROWED);

            bookDao.updateStock(conn, bookId, -1);
            borrowDao.insert(conn, borrow);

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
    public boolean returnBook(Integer borrowId) {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            Borrow borrow = borrowDao.findById(conn, borrowId);
            if (borrow == null || borrow.getStatus() == STATUS_RETURNED) {
                return false;
            }

            borrow.setReturnDate(new Date());
            borrow.setStatus(STATUS_RETURNED);

            borrowDao.update(conn, borrow);
            bookDao.updateStock(conn, borrow.getBookId(), 1);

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
    public Borrow findById(Integer id) {
        return borrowDao.findById(id);
    }

    @Override
    public List<Borrow> findAll() {
        return borrowDao.findAll();
    }

    @Override
    public List<Borrow> findAllWithDetail() {
        return borrowDao.findAllWithDetail();
    }

    @Override
    public List<Borrow> findByUserId(Integer userId) {
        return borrowDao.findByUserId(userId);
    }

    @Override
    public List<Borrow> findByUserIdWithDetail(Integer userId) {
        return borrowDao.findByUserIdWithDetail(userId);
    }

    @Override
    public List<Borrow> findByStatus(Integer status) {
        return borrowDao.findByStatus(status);
    }

    @Override
    public List<Borrow> findByPage(int page, int size) {
        return borrowDao.findByPage(page, size);
    }

    @Override
    public int count() {
        return borrowDao.count();
    }

    @Override
    public int countActive() {
        return borrowDao.countActive();
    }

    @Override
    public int countByUserId(Integer userId) {
        return borrowDao.countByUserId(userId);
    }

    @Override
    public boolean delete(Integer id) {
        return borrowDao.delete(id) > 0;
    }
}
