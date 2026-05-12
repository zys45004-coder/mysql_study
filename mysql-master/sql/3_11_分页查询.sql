-- 分页查询
-- LIMIT 关键字
SELECT * FROM emp LIMIT m, n;
-- m 表示偏移量 (offset), n 表示需要查询的行数
-- 查询 emp 表的前 3 行数据
-- 从第 1 行开始，查询 3 行数据
SELECT * FROM emp LIMIT 0, 3;
-- 如果 m = 0 的话，那么可以省略不写
SELECT * FROM emp LIMIT 3;

-- 需求：查询 30 部门中的两个员工的信息
SELECT * FROM emp WHERE deptno = 30 LIMIT 2;

-- 需求：查询工资最高的那个员工的信息
SELECT * FROM emp ORDER BY sal DESC LIMIT 1;

-- 使用 LIMIT 可以提高查询性能
-- 会查询全表
SELECT * FROM t_user WHERE email = '1@163.com';
-- 查到了数据就不会往下查了
SELECT * FROM t_user WHERE email = '1@163.com' LIMIT 1;

-- 如果是根据主键查询的话，则性能差不多
SELECT * FROM t_user WHERE id = 1;
SELECT * FROM t_user WHERE id = 1 LIMIT 1;

-- 因为根据主键上是有索引的，走索引的话性能很好的

-- 分页查询
-- 每页 10 行数据
-- 查询第一页的数据：
SELECT * FROM t_user LIMIT 0, 10;
-- 查询第二页的数据：
SELECT * FROM t_user LIMIT 10, 10;
-- 查询第三页的数据：
SELECT * FROM t_user LIMIT 20, 10;
-- 查询第四页的数据：
SELECT * FROM t_user LIMIT 30, 10;

-- page_size = 10
-- 页数：page_no = 1
SELECT * FROM t_user LIMIT (page_no - 1) * page_size, page_size;
-- 以上 SQL 的性能很低：随着 m 的增大，SQL 性能越来越差
SELECT * FROM t_user LIMIT 0, 10;

SELECT * FROM t_user LIMIT 100, 10;

SELECT * FROM t_user LIMIT 10000, 10;
SELECT * FROM t_user LIMIT 100000, 10;

SELECT * FROM t_user LIMIT 1000000, 10;
-- 偏移 1000000 也就是意味着要对前面 1000000 行数据一个一个过一遍

-- 如何解决呢？
-- 可以使用主键索引来过滤掉偏移的数据
SELECT * FROM t_user WHERE id > 1000000 LIMIT 10;


