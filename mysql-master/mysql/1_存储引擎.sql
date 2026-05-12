CREATE DATABASE engine;

CREATE TABLE t1 (
 	id INT PRIMARY KEY AUTO_INCREMENT,
 	name VARCHAR(7000)
 );

CREATE TABLE t2 (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(7000)
);

CREATE TABLE t3 (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(7000)
);

CREATE TABLESPACE ts1 Engine=InnoDB;
-- 表空间的名称是：
--  The unique file name is a 128 bit UUID formatted into
-- five groups of hexadecimal numbers separated by dashes
-- (aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee.ibd 中).

CREATE TABLESPACE ts2 ADD DATAFILE 'ts2.ibd' Engine=InnoDB;

CREATE TABLE t4 (c INT PRIMARY KEY) TABLESPACE ts1;
CREATE TABLE t5 (c INT PRIMARY KEY) TABLESPACE ts1;

-- REPEAT aaaaaaaaaaaaaa....aaaa
INSERT t1 VALUES(NULL, REPEAT('a', 7000));
INSERT t1 VALUES(NULL, REPEAT('b', 7000));
-- 7004 * 2 = 14008 字节 ≈ 14KB
-- 一个 page 最多只能存储 2 条行记录
INSERT t1 VALUES(NULL, REPEAT('c', 7000));
-- > 16 KB

USE engine;
DROP TABLE IF EXISTS t2;
CREATE TABLE t2 (
 	id int PRIMARY KEY AUTO_INCREMENT,
 	name varchar(7000)
 ) engine = InnoDB;



delimiter $
CREATE PROCEDURE load_t2(cnt int unsigned)
BEGIN
  declare c varchar(7000) default repeat('a', 7000);
  declare i int;
  set i=1;
  while(i<=cnt)do
    insert into t2 values(null, c);
    set i=i+1;
  end while;
END$
delimiter ;

CALL load_t2(60);


CREATE TABLE t6 (
 	id INT PRIMARY KEY AUTO_INCREMENT,
 	name VARCHAR(7000)
 ) engine=MyISAM;

CREATE TABLE t7(id INT PRIMARY KEY, c INT) engine=Memory;
CREATE TABLE t8(id INT PRIMARY KEY, c INT) engine=innodb;
INSERT INTO t7 VALUES(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(0,0);
INSERT INTO t8 VALUES(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(0,0);

-- 实际上，内存表也是支持 B-Tree 索引的。
-- 在 id 列上创建一个 B-Tree 索引，SQL 语句可以这么写：
ALTER TABLE t7 ADD INDEX a_btree_index USING btree (id);