-- 1. 非空约束
-- 要求一个字段的值不能为空
-- 会员表 member
CREATE TABLE member (
	mid_ INT UNSIGNED,
	name VARCHAR(50) NOT NULL DEFAULT 'test'
);
INSERT INTO member(mid_, name) VALUES (1, 'douma');
-- 不能将 null 插入到一个有非空约束的字段中
INSERT INTO member(mid_, name) VALUES (2, null);
INSERT INTO member(mid_) VALUES (2);

-- 2. 唯一约束
DROP TABLE IF EXISTS member;
CREATE TABLE member (
	mid_ INT UNSIGNED,
	name VARCHAR(50) NOT NULL DEFAULT 'test',
	email VARCHAR(50) UNIQUE
);
INSERT INTO member(mid_, name, email) VALUES (1, 'douma', 'tangwq_ok@163.com');
-- 插入重复的值的话，则会报错
INSERT INTO member(mid_, name, email) VALUES (2, 'jeffy', 'tangwq_ok@163.com');

-- 3. 主键约束
-- 要求：必须非空，且必须唯一
-- 主键约束 = 非空约束 + 唯一约束
DROP TABLE IF EXISTS member;
CREATE TABLE member (
	mid_ INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	name VARCHAR(50) NOT NULL DEFAULT 'test',
	email VARCHAR(50) UNIQUE
);

INSERT INTO member(name, email) VALUES ('douma', 'tangwq_ok@163.com');
INSERT INTO member(name, email) VALUES ('jeffy', 'twq@163.com');
INSERT INTO member(name, email) VALUES ('kathy', 'kathy@163.com');


-- 4. 检查约束
DROP TABLE IF EXISTS member;
CREATE TABLE member (
	mid_ INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	name VARCHAR(50) NOT NULL DEFAULT 'test',
	email VARCHAR(50) UNIQUE,
	age SMALLINT UNSIGNED CHECK(age > 0 AND age < 200),
	gender ENUM('MALE', 'FEMALE')
);
INSERT INTO member(name, email, age, gender) VALUES ('douma', 'tangwq_ok@163.com', 120, 'KAYYY');

-- 5. 外键约束
-- 一个学生 (student) 可以有多本书 (book)
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS book;
CREATE TABLE student( -- 父表(主表)
    sid INT UNSIGNED,
    name VARCHAR(40) NOT NULL,
    PRIMARY KEY(sid)
);

CREATE TABLE book( -- 子表(从表)
    bid INT UNSIGNED,
    title VARCHAR(50) NOT NULL,
    sid INT UNSIGNED, -- 表示这本书是哪一个学生的
    CONSTRAINT fk_sid FOREIGN KEY(sid) REFERENCES student(sid) -- 定义外键约束
);

INSERT INTO student(sid, name) VALUES(1,'zhangsan');
INSERT INTO student(sid, name) VALUES(2,'lisi');

INSERT INTO book(bid,title,sid) VALUES(10,'高性能MySQL',1);
INSERT INTO book(bid,title,sid) VALUES(11,'MySQL 技术内幕：InnoDB 存储引擎',1);
INSERT INTO book(bid,title,sid) VALUES(12,'SQL 必知必会',2);
INSERT INTO book(bid,title,sid) VALUES(13,'深入理解MySQL核心技术',2);

INSERT INTO book(bid,title,sid) VALUES(20,'mysql action', 2);

-- 外键有很多的限制：
-- 1. 必须是有唯一约束或者主键约束的字段才能作另一张表的外键
CREATE TABLE book1(
    bid INT UNSIGNED,
    title VARCHAR(50) NOT NULL,
    sid INT UNSIGNED, -- 表示这本书是哪一个学生的
    CONSTRAINT fk_title FOREIGN KEY(title) REFERENCES student(name) -- 定义外键约束
);

-- 2. 如果现在父表中的某一行数据有对应的子表数据，
-- 那么必须先删除子表中的数据之后才可以删除父表中的数据
SELECT * FROM student;
DELETE FROM student WHERE sid = 1;

-- 首先要删除子表的对应的数据
DELETE FROM book WHERE sid = 1;
-- 然后删除父表对应的数据
DELETE FROM student WHERE sid = 1;

-- 3. 假设现在想删除父表，那么必须先删除子表，才能再删除父表
-- 先删除子表
DROP TABLE book;
-- 再删除父表
DROP TABLE member;
