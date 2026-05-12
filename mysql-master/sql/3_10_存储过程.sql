-- 存储过程 PROCEDURE
-- 存储过程：可以在服务端一次执行多条 SQL

-- 创建一张 t_user 表
CREATE TABLE t_user(
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(50) NOT NULL,
    password VARCHAR(10)
);

-- SQL 结束符默认是 ;
-- -- 定义 $ 为 SQL 结束符
delimiter $

-- 需求，往 t_user 表中插入 1000000 条数据
-- 入参
CREATE PROCEDURE add_t_user(IN n INT)
BEGIN
DECLARE i INT;
SET i = 0;
WHILE i < n DO
INSERT INTO t_user VALUES(null, CONCAT(i + 1, '@163.com'), i + 1);
SET i = i + 1;
END WHILE;
END $

-- 重新定义 ; 为 SQL 结束符
delimiter ;

CALL add_t_user(1000000);


