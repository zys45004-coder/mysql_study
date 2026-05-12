-- 在语法上，子查询是可以放在：
-- 1. WHERE 子句
-- 2. HAVING 子句
-- 3. FROM 子句

-- 在 HAVING 子句中使用子查询
-- 需求：查询部门编号、雇员人数、平均工资，并且要求这些部门的平均工资高于公司平均薪资
-- 1. 查询公司平均薪资
SELECT AVG(sal) FROM emp;
-- 2. 部门编号、雇员人数、平均工资
SELECT
    deptno, COUNT(*), AVG(sal)
FROM emp
GROUP BY deptno
HAVING AVG(sal) > (SELECT AVG(sal) FROM emp);

-- FROM 子句中放子查询
-- 需求：查询出每个部门的编号、名称、位置、部门人数、平均工资
-- 1. 查询出部门的编号、名称、位置
SELECT deptno, dname, loc FROM dept;
-- 2. 部门的编号、部门人数、平均工资
-- 临时表
SELECT deptno, COUNT(empno) cnt, ROUND(AVG(sal), 2) avg_salary
FROM emp
GROUP BY deptno;
-- 3. 查询出每个部门的编号、名称、位置、部门人数、平均工资
-- 4 * 4 = 16
SELECT
    d.deptno, d.dname, d.loc, temp.cnt, temp.avg_salary
FROM dept d JOIN (SELECT deptno, COUNT(empno) cnt, ROUND(AVG(sal), 2) avg_salary
                  FROM emp
                  GROUP BY deptno) temp USING(deptno);

-- 完全可以使用 GROUP BY 来实现：
-- 4 * 15 = 60
SELECT
    d.deptno, d.dname, d.loc,
    COUNT(e.empno) cnt, ROUND(AVG(e.sal), 2) avg_salary
FROM dept d JOIN emp e USING(deptno)
GROUP BY d.deptno, d.dname, d.loc;

-- 在 FROM 子句中使用子查询可以减少笛卡儿积的数据量

-- 需求：查询所有在部门 SALES 工作的员工
-- 的编号、姓名、基本工资、奖金、职位、雇佣日期、部门的最高和最低工资
-- 1. 查询名字为 SALES 部门的部门编号
SELECT deptno FROM dept WHERE dname = 'SALES';
-- 2. 查询所有在部门 SALES 工作的员工的编号、姓名、基本工资、奖金、职位、雇佣日期
SELECT
   empno, ename, sal, comm, job, hiredate
FROM emp
WHERE deptno = (SELECT deptno FROM dept WHERE dname = 'SALES');
-- 3. 查询部门的最高和最低工资
SELECT deptno, MAX(sal) max_sal, MIN(sal) min_sal
FROM emp
GROUP BY deptno;
-- 4. 查询所有在部门 SALES 工作的员工的编号、姓名、基本工资、奖金、职位、雇佣日期、
-- 部门的最高和最低工资
SELECT
   empno, ename, sal, comm, job, hiredate, temp.max_sal, temp.min_sal
FROM emp e JOIN (SELECT deptno, MAX(sal) max_sal, MIN(sal) min_sal
                 FROM emp
                 GROUP BY deptno) temp USING(deptno)
WHERE deptno = (SELECT deptno FROM dept WHERE dname = 'SALES');

SELECT
   empno, ename, sal, comm, job, hiredate, MAX(sal) max_sal, MIN(sal) min_sal
FROM emp e
GROUP BY empno, ename, sal, comm, job, hiredate;