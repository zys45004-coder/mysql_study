----  SQL 分类 ------
-- 1. DDL (Data Definition Language) 数据定义语言
-- 定义数据库对象：数据库、表和列

CREATE DATABASE douma;
DROP DATABASE douma;

CREATE TABLE player (
	player_id int PRIMARY KEY AUTO_INCREMENT,
	player_name varchar(255) NOT NULL
);

-- 创建表结构的语法是这样的：
CREATE TABLE [table_name] (字段名 数据类型 [约束],......);
DROP TABLE player;

-- 修改表结构
-- 添加字段，比如我在数据表中添加一个 age 字段，类型为 TINYINT UNSIGNED
ALTER TABLE player ADD(age TINYINT UNSIGNED);
-- 修改字段名，将 age 字段改成player_age
ALTER TABLE player RENAME COLUMN age TO player_age;
-- 修改字段的数据类型，将player_age的数据类型设置为float(3,1)
ALTER TABLE player MODIFY player_age FLOAT(3, 1);
-- 删除字段, 删除刚才添加的 player_age 字段
ALTER TABLE player DROP COLUMN player_age;

-- 2. DML (Data Manipulation Language) 数据操作语言
----- INSERT INTO 插入行记录
INSERT INTO table_name(字段1, 字段2, 字段3, .....) VALUES (值1, 值2, 值3, .....)
----- DELETE TABLE 删除行记录
DELETE FROM table_name WHERE 条件

----- UPDATE TABLE 修改行记录
UPDATE table_name SET 字段1 = 新的值, 字段2 = 新的值, ... WHERE 条件

-- 3. DCL (Data Control Language) 也就是数据控制语言，我们用它来定义访问权限和安全级别

-- 4. DQL (Data Query Language) 也就是数据查询语言 (SELECT)，我们用它查询想要的记录，它是 SQL 语言的重中之重。在实际的业务中，我们绝大多数情况下都是在和查询打交道，因此学会编写正确且高效的查询语句，是学习的重点