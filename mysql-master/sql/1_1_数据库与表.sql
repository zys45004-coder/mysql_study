-- 1. 数据库
-- 查看有多少个数据库
SHOW DATABASES;
-- 进入 mysql 数据库
USE mysql;
-- 查看有哪些表
SHOW TABLES;

-- 创建一个名为 douma 的数据库
-- 在 MySQL 的数据目录下 (/var/lib/mysql) 会创建一个名为 douma 的文件目录，
-- 用于存放这个数据库中的所有的数据
CREATE DATABASE douma;
-- 切换到 douma 数据
USE douma;
-- 查看有哪些表
SHOW TABLES;

-- 可以创建多个数据库
-- 在 MySQL 的数据目录下 (/var/lib/mysql) 会创建一个名为 douma_2 的文件目录，
CREATE DATABASE douma_2;
-- 删除执行的数据库
DROP DATABASE douma_2;

-- 2. 表结构
-- 切换到 douma 数据库
USE douma;
-- 创建一张名为 person 的表
-- 在 MySQL 的数据目录下 (/var/lib/mysql) 的 douma 目录下会创建一个名为 person.ibd 的文件
-- person.ibd 文件就是存储了这张表所有的行记录数据
CREATE TABLE person (
    id_card VARCHAR(20),
	name VARCHAR(20),
    year INT,
    month INT,
    day INT,
    gender VARCHAR(6),
    email VARCHAR(60)
);
-- 查看当前数据库中的表
SHOW TABLES;
-- 往表中插入数据 (将数据写到 /var/lib/mysql/douma/person.ibd 文件中)
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232919800620', 'Douma', 1980, 6, 20, 'MALE', 'douma_twq@163.com');
-- 查询 person 表中的数据
SELECT * FROM person;
-- 继续往表中插入 9 条数据
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232919800715', 'Jane', 1980, 7, 15, 'FEMALE', 'jane@example.com');
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232919910813', 'George', 1991, 8, 13, 'MALE', 'george@example.com');
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232919910912', 'Bob', 1991, 9, 12, 'MALE', 'bob@example.com');
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232920001217', 'Tom', 2000, 12, 17, 'FEMALE', 'tom@example.com');
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232919910123', 'Jeffy', 1991, 1, 23, 'FEMALE', 'jeffy@example.com');
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232919980204', 'Kathy', 1998, 2, 4, 'MALE', 'kathy@example.com');
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232919980925', 'Echo', 2000, 9, 25, 'MALE', 'echo@example.com');
INSERT INTO person (id_card, name, year, month, day, gender, email) VALUES ('36232920000727', 'LiLei', 2000, 7, 27, 'FEMALE', 'lilei@example.com');

-- 查询 person 表中的数据
SELECT * FROM person;

-- 问题：查询有多少个男的，有多少个女的？
SELECT
    gender, COUNT(*)
FROM person
GROUP BY gender;

-- 问题：不同年份出生的人的数量
SELECT
    year, COUNT(*)
FROM person
GROUP BY year;

-- 使用 mysql 数据库
USE mysql;
-- 以下查询将报错，因为 mysql 数据库中是没有 person 表的
SELECT * FROM person;
-- person 表是在 douma 这个数据库中的，我们应该这样查询
SELECT * FROM douma.person;
-- 使用 douma 数据库的话，就不需要加上数据库前缀了
USE douma;
SELECT * FROM person;