-- DDL 和 DML 补充
-- 另外一种创建表的方式：
-- 创建一张表，并且将子查询查询的数据插入到这张新表中
CREATE TABLE 表名 AS 子查询;
-- new_emp：
-- 一 表结构和 emp 一样
-- 二 插入部门 20 和部门 30 的员工
CREATE TABLE new_emp AS SELECT * FROM emp WHERE deptno IN(20, 30);
-- 将子查询中的 SELECT 子句中的字段作为新的表的字段
CREATE TABLE t_emp AS SELECT empno, ename, job FROM emp WHERE deptno IN(20, 30);

-- 需求：创建一张表，表名是 employee, 这张表的表结构和 emp 保持一模一样
CREATE TABLE employee AS SELECT * FROM emp WHERE 1 <> 1;

-- 如果有一个复杂查询的数据我们需要查询多次
-- 我们可以一次性的将复杂查询的结果放到一张表中
CREATE TABLE emp_statistic_info
AS
SELECT
 e.empno, e.ename, e.sal, e.job, e.hiredate,
 d.dname, d.loc,
 m.ename mgr_name,
 s.grade,
 temp.cnt, temp.avg_sal, temp.avg_hireyears
FROM emp e JOIN dept d USING(deptno)
LEFT JOIN emp m ON e.mgr = m.empno
JOIN salgrade s ON e.sal BETWEEN s.losal AND s.hisal
JOIN (SELECT
         deptno,
         COUNT(empno) cnt,
         ROUND(AVG(sal), 2) avg_sal,
         ROUND(AVG(TIMESTAMPDIFF(YEAR, hiredate, CURRENT_DATE)), 2) avg_hireyears
      FROM emp
      GROUP BY deptno) temp ON e.deptno = temp.deptno
WHERE e.sal > (SELECT AVG(sal) FROM emp);

-- DML
--------------------------------------- 表的增删改  ---------------------------
-- 增
-- INSERT 子句向表中增加一条记录
INSERT INTO new_emp(empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUE(9999, 'jeffy', 'CLERK', 7902, '1988-10-30', 2000, 200, 30);

INSERT INTO new_emp(empno, ename, job, hiredate, sal, deptno)
VALUES
(7777, 'twq', 'SALESMAN', '1988-11-30', 1000, 20),
(6666, 'douma', 'MANAGER', '1993-11-30', 1300, 20),
(5555, 'lisi', 'MANAGER', '1981-11-30', 2345, 10);

INSERT INTO new_emp
VALUE(2222, 'zhansan', 'CLERK', 7902, '1988-10-30', 2000, 200, 30);

-- 插入数据的方式
INSERT INTO 表名 子查询
SELECT * FROM emp WHERE deptno = 10;
-- 将 emp 中部门 10 的三个雇员的数据插入到 new_emp 中
INSERT INTO new_emp SELECT * FROM emp WHERE deptno = 10;

-- 改 (UPDATE)
-- 需求：将 SMITH(员工编号是7369) 的工资修改为 3000 元，并且每个月有 500 元的奖金
SELECT * FROM new_emp WHERE empno = 7369;

-- 需求：将工资低于平均工资的雇员的基本工资上涨 20%。
-- 确定有哪些员工的工资低于平均工资
SELECT * FROM new_emp WHERE sal < (SELECT AVG(sal) FROM new_emp);
SET @avg_sal = 0;
SELECT AVG(sal) INTO @avg_sal FROM new_emp;
UPDATE new_emp SET sal = sal * 1.2 WHERE sal < @avg_sal;

-- 需求：一次性上涨公司全部雇员的基本工资，每个雇员的基本工资上涨 10%。
UPDATE new_emp SET sal = sal * 1.1;

-- 删 （DELETE）
-- 需求：删除雇员编号是 7566 的雇员信息
SELECT * FROM new_emp WHERE empno = 7566;
DELETE FROM new_emp WHERE empno = 7566;

-- 需求：想删除部门 30 内的所有员工
SELECT * FROM new_emp WHERE deptno = 30;
DELETE FROM new_emp WHERE deptno = 30;

-- 需求：删除雇员编号为 7369, 7566, 7788 的雇员信息
SELECT * FROM new_emp WHERE empno IN(7369, 7566, 7788);
DELETE FROM new_emp WHERE empno IN(7369, 7566, 7788);

-- 需求：删除所有在 1987 年雇佣的雇员
SELECT * FROM new_emp WHERE YEAR(hiredate) = '1987';
DELETE FROM new_emp WHERE YEAR(hiredate) = '1987';

-- 需求：删除公司工资最高的员工
SET @max_sal = 0;
SELECT MAX(sal) INTO @max_sal FROM new_emp;
DELETE FROM new_emp WHERE sal = @max_sal;
