-- 单表查询
-- 8 字段 14 条记录
SELECT * FROM emp;

-- 3 字段 4 条记录
SELECT * FROM dept;

-- 多表查询
-- 11 字段（8 + 3） 56 条记录(每个雇员对应着 4 条部门记录，14 * 4)
-- emp 表称为左表，dept 称为右表
SELECT * FROM emp, dept;
-- 11 个字段，56 条数据(每个部门 14 条，4 * 14)
SELECT * FROM dept, emp;

-- 笛卡儿积：数据量膨胀(两张表数据量的乘积)
-- 消除笛卡儿积，通过两张表的关联字段进行消除笛卡儿积
-- emp.deptno = dept.deptno
-- 11 个字段，14 条记录
-- 关联查询、多表查询、多表关联查询
SELECT * FROM emp, dept WHERE emp.deptno = dept.deptno;

-- 需求：查询每个员工的编号、姓名、职位、基本工资、部门名称、部门位置信息。
-- 1. 需要查询的表：
--      员工的编号、姓名、职位、基本工资：emp
--      部门名称、部门位置：dept
-- 2. 利用关联字段来消除笛卡儿积：emp.deptno = dept.deptno
SELECT
    e.empno, e.ename, e.job, e.sal,
    d.dname, d.loc
FROM emp e, dept d
WHERE e.deptno = d.deptno;

-- 需求：查询每个雇员的编号、姓名、雇佣日期、基本工资、工资等级
-- 1. 需要查询的表
--    雇员的编号、姓名、雇佣日期、基本工资 ：emp
--    工资等级 ：salgrade
-- 2. 消除笛卡儿积： emp.sal BETWEEN salgrade.losal AND salgrade.hisal
SELECT
    e.empno, e.ename, e.hiredate, e.sal,
    s.grade
FROM emp e, salgrade s
WHERE e.sal BETWEEN s.losal AND s.hisal;

-- 需求：查询每个雇员的姓名、职位、基本工资、部门名称、工资所在公司的工资等级
-- 1. 查询的表：
--    雇员的姓名、职位、基本工资 ：emp
--    部门名称 ：dept
--    工资等级 : salgrade
-- 2. 关联字段：
--    emp.deptno = dept.deptno
--    emp.sal BETWEEN salgrade.losal AND salgrade.hisal
SELECT
    e.ename, e.job, e.sal,
    d.dname,
    s.grade
FROM emp e, dept d, salgrade s
WHERE e.deptno = d.deptno
AND e.sal BETWEEN s.losal AND s.hisal;

-- 关联查询、多表查询、多表关联查询
-- 表的连接查询，两种
-- 内连接
INSERT INTO emp(empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES(8888, '老汤', 'CLERK', 7902, '1999-10-10', 2000, null, 50);
-- 内连接的特点：
-- 左表没有的数据在连接查询结果中不会出现
-- 右表没有的数据在连接查询结果中也不会出现
-- 只有左表和右表中都存在的数据才会显示到连接查询的结果中
SELECT *
FROM emp, dept
WHERE emp.deptno = dept.deptno;

-- 我们也可以使用关键字 JOIN ... ON ...
SELECT *
FROM emp e JOIN dept d ON e.deptno = d.deptno; -- 等值连接
-- USING 有局限性：两张表的关联字段是一样的时候才可以使用
SELECT *
FROM emp e JOIN dept d USING(deptno);

SELECT
    e.empno, e.ename, e.hiredate, e.sal,
    s.grade
FROM emp e JOIN salgrade s
ON e.sal BETWEEN s.losal AND s.hisal;

-- 外连接：左外连接、右外连接、全外连接
-- 左外连接：左表数据全部显示，右表数据如果不存在的话则显示为 null
SELECT *
FROM emp e LEFT  JOIN dept d ON e.deptno = d.deptno;
-- 右外连接：右表数据全部显示，左表数据如果不存在的话则显示为 null
SELECT *
FROM emp e RIGHT JOIN dept d ON e.deptno = d.deptno;

-- 全外连接：左表、右表的数据全部显示，如果没有数据的就显示为 null
-- MySQL 不支持全外连接
SELECT *
FROM emp e FULL JOIN dept d ON e.deptno = d.deptno;
-- 全外连接  UNION
-- UNION ALL：不去重
SELECT * FROM emp e LEFT JOIN dept d ON e.deptno = d.deptno
UNION
SELECT * FROM emp e RIGHT JOIN dept d ON e.deptno = d.deptno;

-- 以上 OUTER 关键字可以省略

-- 自身关联(表自己与自己关联)
-- 需求：查询出每个雇员的编号、姓名及其上级领导的编号、姓名
-- 1. 需要查询的表：
--    雇员的编号、姓名 ：emp
--    上级领导的编号、姓名 ：emp
-- 2. 关联字段：emp.mgr = emp.empno
SELECT
    e.empno, e.ename,
    m.empno, m.ename
FROM emp e JOIN emp m ON e.mgr = m.empno;
-- 要求：没有领导的员工，也需要查询出来，显示左表的所有数据
SELECT
    e.empno, e.ename,
    m.empno, m.ename
FROM emp e LEFT JOIN emp m ON e.mgr = m.empno;


-- 需求：查询出在 1981 年雇佣的全部雇员的编号、姓名、雇佣日期(按照年/月/日显示)、
-- 工作、领导姓名、雇员月工资、雇员年工资(基本工资+奖金)、雇员工资等级、
-- 部门编号、部门名称、部门位置，并且要求这些雇员的月基本工资在 1500~3500 元之间；
-- 将最后的结果按照年工资的降序排列，如果年工资相等，则按照工作时间进行排序

-- 1. 需要查询的表：
--    雇员的编号、姓名、雇佣日期(按照年/月/日显示)、工作、雇员月工资、雇员年工资(基本工资+奖金) ：emp
--    领导姓名 : emp
--    部门编号、部门名称、部门位置 : dept
--    雇员工资等级 ： salgrade
-- 2. 确定关联字段：
--    emp 和 emp 表：emp.mgr = emp.empno
--    emp 和 dept 表：emp.deptno = dept.deptno
--    emp 和 salgrade : emp.sal BETWEEN salgrade.losal AND salgrade.hisal

-- 步骤一：在 1981 年雇佣的全部雇员的编号、姓名、雇佣日期(按照年/月/日显示)、工作、雇员月工资、雇员年工资(基本工资+奖金)
-- 要求这些雇员的月基本工资在 1500~3500 元之间
-- 两个条件：YEAR(hiredate) = '1981' AND sal BETWEEN 1500 AND 3500
SELECT
    e.empno,
    e.ename,
    DATE_FORMAT(e.hiredate, '%Y/%m/%d') hiredate,
    e.job,
    e.sal,
    (e.sal * 12 + IFNULL(e.comm, 0)) year_sal
FROM emp e
WHERE YEAR(e.hiredate) = '1981' AND e.sal BETWEEN 1500 AND 3500;

-- 步骤二：关联 emp 表，查询领导姓名
SELECT
    e.empno,
    e.ename,
    DATE_FORMAT(e.hiredate, '%Y/%m/%d') hiredate,
    e.job,
    e.sal,
    (e.sal * 12 + IFNULL(e.comm, 0)) year_sal,
    m.ename manager_name
FROM emp e JOIN emp m ON e.mgr = m.empno
WHERE YEAR(e.hiredate) = '1981' AND e.sal BETWEEN 1500 AND 3500;

-- 步骤三：关联 dept 表，查询部门编号、部门名称、部门位置
SELECT
    e.empno,
    e.ename,
    DATE_FORMAT(e.hiredate, '%Y/%m/%d') hiredate,
    e.job,
    e.sal,
    (e.sal * 12 + IFNULL(e.comm, 0)) year_sal,
    m.ename mgr_name,
    d.deptno,
    d.dname,
    d.loc
FROM emp e JOIN emp m ON e.mgr = m.empno
JOIN dept d ON e.deptno = d.deptno
WHERE YEAR(e.hiredate) = '1981' AND e.sal BETWEEN 1500 AND 3500;

-- 步骤四：关联 salgrade 表，查询雇员工资等级
SELECT
    e.empno,
    e.ename,
    DATE_FORMAT(e.hiredate, '%Y/%m/%d') hiredate,
    e.job,
    e.sal,
    (e.sal * 12 + IFNULL(e.comm, 0)) year_sal,
    m.ename mgr_name,
    d.deptno,
    d.dname,
    d.loc,
    s.grade
FROM emp e JOIN emp m ON e.mgr = m.empno
JOIN dept d ON e.deptno = d.deptno
JOIN salgrade s ON e.sal BETWEEN s.losal AND s.hisal
WHERE YEAR(e.hiredate) = '1981' AND e.sal BETWEEN 1500 AND 3500;

-- 步骤五：排序
SELECT
    e.empno,
    e.ename,
    DATE_FORMAT(e.hiredate, '%Y/%m/%d') hiredate,
    e.job,
    e.sal,
    (e.sal * 12 + IFNULL(e.comm, 0)) year_sal,
    m.ename mgr_name,
    d.deptno,
    d.dname,
    d.loc,
    s.grade
FROM emp e JOIN emp m ON e.mgr = m.empno
JOIN dept d ON e.deptno = d.deptno
JOIN salgrade s ON e.sal BETWEEN s.losal AND s.hisal
WHERE YEAR(e.hiredate) = '1981' AND e.sal BETWEEN 1500 AND 3500
ORDER BY year_sal DESC, hiredate ASC;

-- 查询 SQL 的语法 （SQL 1999）
SELECT [DISTINCT] * | 字段名 [[AS] 别名], 字段名 [[AS] 别名],......
[FROM 表名 [别名]]
[[INNER] JOIN 表名 [别名] USING(关联字段)]
[[INNER] JOIN 表名 [别名] ON 关联条件]
[LEFT | RIGHT | FULL [OUTER] JOIN 表名 [别名] ON(关联条件)]
[WHERE 条件1 AND | OR 条件2.....]
[ORDER BY 字段名 [DESC | ASC], 字段名 [DESC | ASC], ....]

-- 查询 SQL 中子句的执行顺序：
-- 1. 先执行 FROM 子句：确定需要查询的表
-- 2. 再执行 WHERE 子句：过滤掉不符合条件的数据记录
-- 3. 再执行 SELECT 子句：查询出指定的字段的值
-- 4. 最后执行 ORDER BY 子句：对查询出来的结果进行排序