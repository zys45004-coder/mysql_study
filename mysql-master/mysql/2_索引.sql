-- 准备数据
-- 数据位置：https://dev.mysql.com/doc/index-other.html
-- 下载 sakila database 的数据 sakila-db.tar.gz

-- 1. 建表的时候就加辅助索引
CREATE TABLE t_user(
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(50) NOT NULL,
    password VARCHAR(10),
    INDEX email_idx(email)
);

-- 2. 修改表结构
-- 执行这个语句的时候就在创建索引，需要一定的时间
CREATE INDEX email_idx ON t_user(email);
-- 删除索引
ALTER TABLE t_user DROP INDEX email_idx;

-- 或者执行
ALTER TABLE t_user ADD INDEX (email);



-- 主键索引、辅助索引中的普通索引 (key 可以重复)
-- 唯一索引 (key 不可以重复)
CREATE DATABASE index_s;
CREATE TABLE student (
	uid INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(50) UNIQUE,
    name VARCHAR(10) NOT NULL,
    age TINYINT UNSIGNED NOT NULL,
    gender ENUM('0', '1') NOT NULL
) engine=innodb;

-- 插入 1000000 条数据
DROP PROCEDURE add_student;

delimiter $
CREATE PROCEDURE add_student(IN n INT)
BEGIN
DECLARE i INT;
SET i = 0;
WHILE i < n DO

INSERT INTO student VALUES(null,
 CONCAT(SUBSTR(UUID(), 1, 10), i, '@qq.com'),
 SUBSTR(UUID(), 1, 10),
 FLOOR(10 + RAND() * (100 - 10)),
 CAST(ROUND(RAND()) AS CHAR));

SET i = i + 1;
END WHILE;
END $
delimiter ;

CALL add_student(1000000);


