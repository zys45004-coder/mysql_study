-- 单行函数
-- 要求：对于日薪，有小数点的话，就只保留 2 位小数
-- ROUND
-- 单行函数：输入是一行，输出也是一行
SELECT
    e.empno,
    e.ename,
    (e.sal + 200) * 12 + 5000 year_sal,
    e.sal / 30 day_sal,
    ROUND(e.sal / 30, 2) round_day_sal,
    '元' sal_unit
FROM emp e;

-- 需求：将雇员表中所有雇员的姓名小写
-- LOWER 也是单行函数
SELECT ename, LOWER(ename) FROM emp;

-- 单行函数分为 5 大类：
-- 1. 字符串函数：操作字符串的函数，输入是字符串的函数，VARCHAR 类型、CHAR 类型
-- 2. 数值函数：输入是数值的函数，INT、DECIMAL、FLOAT、DOUBLE 类型
-- 3. 日期函数：输入是日期的函数，DATE 类型
-- 4. 转换函数：字符串、数值、日期之间的转换的函数
-- 5. 通用函数：数据库特有的一些函数，比如 IFNULL、CASE...WHEN
