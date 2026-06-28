CREATE DATABASE IF NOT EXISTS library_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE library_db;

CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    role INT DEFAULT 0,
    avatar VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS book (
    id INT PRIMARY KEY AUTO_INCREMENT,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(50) NOT NULL,
    publisher VARCHAR(100),
    publish_date DATE,
    category VARCHAR(50),
    price DECIMAL(10,2) DEFAULT 0.00,
    stock INT DEFAULT 0,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS borrow (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    status INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES book(id) ON DELETE CASCADE
);

INSERT INTO user (username, password, email, role) VALUES ('admin', 'e10adc3949ba59abbe56e057f20f883e', 'admin@example.com', 1);
INSERT INTO user (username, password, email, role) VALUES ('user1', 'e10adc3949ba59abbe56e057f20f883e', 'user1@example.com', 0);

INSERT INTO book (isbn, title, author, publisher, publish_date, category, price, stock, description) VALUES
('978-7-5327-8210-0', 'Java核心技术', 'Cay S. Horstmann', '机械工业出版社', '2020-01-01', '编程', 129.00, 10, 'Java编程经典教材'),
('978-7-111-54493-7', '深入理解计算机系统', 'Randal E. Bryant', '机械工业出版社', '2016-01-01', '计算机', 128.00, 5, '从程序员的视角详细阐述计算机系统的本质概念'),
('978-7-115-42857-7', 'Python编程：从入门到实践', 'Eric Matthes', '人民邮电出版社', '2020-07-01', '编程', 89.00, 8, 'Python入门经典'),
('978-7-111-40701-0', '数据结构与算法分析', 'Mark Allen Weiss', '机械工业出版社', '2019-01-01', '算法', 79.00, 6, '数据结构与算法经典教材'),
('978-7-115-35837-4', '设计模式：可复用面向对象软件的基础', 'Erich Gamma', '人民邮电出版社', '2015-01-01', '设计', 69.00, 4, '设计模式经典著作'),
('978-7-111-53068-2', '算法导论', 'Thomas H.Cormen', '机械工业出版社', '2019-01-01', '算法', 128.00, 7, '算法领域的经典教材'),
('978-7-115-42546-5', '深入理解Java虚拟机', '周志明', '人民邮电出版社', '2019-12-01', 'Java', 89.00, 12, 'Java虚拟机权威指南'),
('978-7-111-44450-5', '计算机网络：自顶向下方法', 'James Kurose', '机械工业出版社', '2021-01-01', '网络', 99.00, 6, '计算机网络经典教材'),
('978-7-115-36842-2', 'MySQL技术内幕：InnoDB存储引擎', '姜承尧', '人民邮电出版社', '2018-01-01', '数据库', 79.00, 8, '深入剖析MySQL InnoDB存储引擎'),
('978-7-115-31344-5', 'Redis设计与实现', '黄健宏', '人民邮电出版社', '2013-06-01', '数据库', 69.00, 5, 'Redis内部实现机制详解'),
('978-7-115-40761-0', 'JavaScript高级程序设计', 'Nicholas C.Zakas', '人民邮电出版社', '2020-10-01', '前端', 129.00, 9, 'JavaScript权威指南'),
('978-7-115-47457-0', 'Vue.js设计与实现', '霍春阳', '人民邮电出版社', '2022-01-01', '前端', 109.00, 7, '深入理解Vue.js内部机制'),
('978-7-115-36697-8', 'React设计模式与最佳实践', 'Michele Bertoli', '人民邮电出版社', '2018-01-01', '前端', 79.00, 4, 'React开发实战指南'),
('978-7-111-60508-0', '深度学习', 'Ian Goodfellow', '人民邮电出版社', '2017-08-01', '人工智能', 169.00, 6, '深度学习领域的奠基之作'),
('978-7-111-55517-8', '机器学习', '周志华', '清华大学出版社', '2016-01-01', '人工智能', 89.00, 10, '机器学习入门经典'),
('978-7-115-41844-2', 'TensorFlow实战Google深度学习框架', '黄文坚', '人民邮电出版社', '2018-08-01', '人工智能', 79.00, 5, 'TensorFlow深度学习实战'),
('978-7-111-52348-5', '操作系统概念', 'Abraham Silberschatz', '机械工业出版社', '2020-01-01', '操作系统', 129.00, 6, '操作系统经典教材'),
('978-7-111-38568-6', 'Linux内核设计与实现', 'Robert Love', '机械工业出版社', '2018-01-01', '操作系统', 69.00, 4, '深入理解Linux内核'),
('978-7-115-39813-4', 'Go程序设计语言', 'Alan A.A.Donovan', '人民邮电出版社', '2017-07-01', '编程', 89.00, 7, 'Go语言权威指南'),
('978-7-115-47777-9', 'Rust权威指南', 'Steve Klabnik', '人民邮电出版社', '2021-07-01', '编程', 119.00, 5, 'Rust编程语言入门经典');

-- 创建索引以优化查询性能
CREATE INDEX idx_book_category ON book(category);
CREATE INDEX idx_book_title ON book(title);
CREATE INDEX idx_user_username ON user(username);
CREATE INDEX idx_borrow_user_status ON borrow(user_id, status);
CREATE INDEX idx_borrow_book ON borrow(book_id);