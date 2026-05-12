-- 查询雇员表所有的数据
SELECT * FROM emp;
-- 先执行 FROM 子句：确定你要查询的表
-- 再执行 SELECT 子句：查询出指定的字段的记录， * 表示查询所有的字段的数据

-- 指定字段查询
SELECT empno, ename FROM emp;
-- 字段的名称、表的名称一般小写
-- 键字一般大写

-- 去重，使用关键字 DISTINCT
SELECT DISTINCT job FROM emp;
-- DISTINCT 用于所有 DISTINCT 后面的指定字段值全部重复的去重
SELECT DISTINCT job, empno FROM emp;
SELECT DISTINCT job, deptno FROM emp;

-- 在 SELECT 子句中支持四则运算(+ - * /)

-- 需求：查询出所有雇员的编号、雇员姓名、每个雇员的年基本工资(年薪)、日薪
-- empno、ename、sal  --> emp
-- 年薪：月基本工资 * 12
-- 月薪：月基本工资 / 30
SELECT empno, ename, sal * 12, sal / 30 FROM emp;

-- 假设：每一个员工每年有 5000 元奖励，每个月有 200 补贴
SELECT empno, ename, (sal + 200) * 12 + 5000 AS year_sal, sal / 30 AS day_sal FROM emp;

-- 别名：AS ，给 SELECT 子句中的查询字段进行别名， AS 可以省略
SELECT
    empno,
    ename,
    (sal + 200) * 12 + 5000 year_sal,
    sal / 30 day_sal
FROM emp;

-- 表名也可以设置别名
SELECT
    e.empno,
    e.ename,
    (e.sal + 200) * 12 + 5000 year_sal,
    e.sal / 30 day_sal
FROM emp e;

-- 在 SELECT 子句中增加一列常量
SELECT
    e.empno,
    e.ename,
    (e.sal + 200) * 12 + 5000 year_sal,
    e.sal / 30 day_sal,
    '元' sal_unit
FROM emp e;

-- 总结下查询 SQL 的语法
SELECT [DISTINCT] * | 字段名 [[AS] 别名], 字段名 [[AS] 别名],.....
FROM 表名 [别名]