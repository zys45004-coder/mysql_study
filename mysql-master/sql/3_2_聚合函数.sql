-- 单行函数：输入是一行，输出也是一行，输入多少行，输出就是多少行
-- 聚合函数：输入是多行，输出就是一行
-- 需求：查询有多少个雇员
SELECT COUNT(*) FROM emp;

-- COUNT() : 查询总记录数
-- AVG() : 查询平均数
-- SUM() : 查询总和
-- MAX() : 查询最大值
-- MIN() : 查询最小值

-- COUNT 的时候，函数的参数可以是常量数值
SELECT COUNT(1) FROM emp;
-- 指定字段进行 COUNT
-- COUNT(主键 id)
SELECT COUNT(empno) FROM emp;

-- COUNT 某个字段的时候，会忽略为 null 的值
SELECT COUNT(comm) FROM emp; -- 4

-- 性能：COUNT(comm) < COUNT(主键 id) < COUNT(1) 约等于 COUNT(*)

-- 需求：查询 emp 表中有多少个工种(工作的种类)
SELECT COUNT(job) FROM emp;
SELECT COUNT(DISTINCT job) FROM emp;

-- 需求：所有雇员的平均薪资是多少
SELECT ROUND(AVG(sal), 2) FROM emp;
-- 需求：所有雇员的薪资总值
SELECT SUM(sal) FROM emp;

-- 查询最高的薪资，最低的薪资是多少
SELECT MAX(sal), MIN(sal) FROM emp;
