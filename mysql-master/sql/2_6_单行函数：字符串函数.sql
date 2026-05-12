-- 1. LOWER ：将字符串转成小写； UPPER：将字符串转成大写
-- dual 是 MySQL 中存在的虚拟表
SELECT LOWER('Jeffy'), UPPER('laotang') FROM dual;
-- LOWER 和 UPPER 可以跟字符串，也可以跟上表中指定的列
SELECT ename, LOWER(ename), UPPER(ename) FROM emp;

-- 需求：查询雇员姓名是 SMITH 的详细信息
-- 可以在 WHERE 子句中使用单行函数
SELECT * FROM emp WHERE ename = UPPER('smith');

-- 需求：查询所有雇员的姓名，并且将雇员姓名中所有的字母 A 替换成字符 _
-- REPLACE ：字符串替换的函数
SELECT ename, REPLACE(ename, 'A', '_') FROM emp;

-- 需求：查询出姓名长度是 5 的所有雇员信息
SELECT * FROM emp WHERE ename LIKE '_____';
-- LENGTH：计算字符串的长度的
SELECT ename, LENGTH(ename) FROM emp;
-- 条件：LENGTH(ename) = 5
SELECT * FROM emp WHERE LENGTH(ename) = 5;

-- SUBSTR : 字符串截取的函数
-- SUBSTR(字段名 | 字符串, 第几个字符开始[, 截取的长度])
-- 第二个参数不能从 0， 而开始，而是从 1 开始，表示第一个字符
-- 截取雇员姓名的前三个字符
SELECT ename, SUBSTR(ename, 1, 3) FROM emp;

-- 需求：查询姓名前 3 个字母是 JAM 的雇员信息
SELECT * FROM emp WHERE SUBSTR(ename, 1, 3) = 'JAM';

-- 需求：查询所有 10 部门雇员的姓名，但是不显示每个雇员姓名的前 3 个字母
SELECT ename, SUBSTR(ename, 4) FROM emp WHERE deptno = 10;

-- 需求：查询每个雇员姓名及其姓名的后 4 个字母
-- 姓名的长度是不一定的，SMITH，LAOTANG
-- 第二个参数为负数，表示从后往前计算
SELECT ename, SUBSTR(ename, -4) FROM emp;

-- INSTR ：找出子字符串在父字符串中的位置
SELECT
    INSTR('douma, shake you code', 'shake') s1,
    INSTR('douma, shake you code', 'douma') s2,
    INSTR('douma, shake you code', 'sql') s3
FROM dual;
-- INSTR(父字符串, 子字符串)，子字符串在父字符串中出现的位置，如果不存在的话返回 0
-- 使用 INSTR 和 SUBSTR 组合截取特定的字符串，
-- 比如我们想截取 job 中的子字符串 MAN。
SELECT job, SUBSTR(job, INSTR(job, 'MAN'), 3) FROM emp;
SELECT * FROM emp WHERE SUBSTR(job, INSTR(job, 'MAN'), 3) = 'MAN';

SELECT * FROM emp WHERE job LIKE '%MAN%';

-- RPAD 和 LPAD ：如果字符串长度不够，则进行补充
SELECT RPAD('老汤', 10, '*') FROM dual;
SELECT LPAD('老汤', 10, '*') FROM dual;

SELECT RPAD('douma', 2, '*') FROM dual;
SELECT LPAD('douma', 2, '*') FROM dual;

-- TRIM ：去掉字符串的左右空格
SELECT '   LAOTANG     ' FROM dual;
-- LTRIM ：去掉左边的空格
SELECT LTRIM('   laotang     ') FROM dual;
-- RTRIM : 去掉右边的空格
SELECT RTRIM(LTRIM('   laotang     ')) FROM dual;
