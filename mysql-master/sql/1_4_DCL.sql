
-- DCL (Data Control Language) 也就是数据控制语言，
-- 我们用它来定义访问权限和安全级别

-- 在安装 MySQL 的时候，会创建一个名为 'root'@'localhost' 的用户

grep 'temporary password' /var/log/mysqld.log

-- 用户：用户名 (user) + 地址 (host)

mysql -h 192.168.126.130 -P 3306 -u root -p

-- 可以先去掉设置密码的策略
SET GLOBAL validate_password.policy = LOW;
SET GLOBAL validate_password.length = 1;

-- 创建用户：'root'@'192.168.126.1'
CREATE USER 'root'@'192.168.126.1' IDENTIFIED BY '123456';

-- 如果要创建一个名为 douma 的用户，并且可以在任何机器上登录的话
CREATE USER 'douma'@'%' IDENTIFIED BY '123456';

-- 为什么在 root'%'localhost' 用户下可以创建数据库
-- 而在 'douma'@'%' 用户下则不能呢？
-- 这个是因为两个用户的执行权限不一样

-- 如何查看用户的执行权限呢？
SELECT * FROM mysql.user;

-- 在 'root'@'localhost' 用户下才可以为  'douma'@'%'  赋予权限
-- 赋值最高的权限
GRANT ALL PRIVILEGES ON *.* TO 'douma'@'%' WITH GRANT OPTION;

-- 一般在生产环境上要合理控制用户权限的范围
-- 要回收上面的 grant 语句赋予的权限
REVOKE ALL PRIVILEGES ON *.* FROM 'douma'@'%';

-- 除了全局权限，MySQL 也支持库级别的权限定义
-- 如果要让用户 douma 拥有数据库 douma 的所有权限
GRANT ALL PRIVILEGES ON douma.* TO 'douma'@'%' WITH GRANT OPTION;
-- 再查询这个用户的权限信息
SELECT * FROM mysql.db WHERE user = 'douma'\G;
-- 收回 douma 数据库的权限
REVOKE ALL PRIVILEGES ON douma.* FROM 'douma'@'%';

-- 除了 db 级别的权限外，MySQL 支持更细粒度的表权限和列权限
-- 在 root 用户下执行：
USE douma;
CREATE TABLE t1(id INT, a INT);
CREATE TABLE t2(c INT, d INT);
-- 将表 t1 的权限赋给 douma 用户
GRANT ALL PRIVILEGES ON douma.t1 TO 'douma'@'%' WITH GRANT OPTION;
-- 将表 t2 中的列 c 的查询权限和 列 c 以及列 d 的插入权限赋给 douma 用户
GRANT SELECT(c), INSERT(c, d) ON douma.t2 TO 'douma'@'%' WITH GRANT OPTION;