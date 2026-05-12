-- 子查询
-- 需求: 查询出雇员中工资最低的那个雇员的全部信息
-- 步骤一：查询出 emp 表中最低的工资
SELECT MIN(sal) FROM emp;
-- 步骤二：查询出工资等于 800 的这个雇员的信息
SELECT * FROM emp WHERE sal = 800;

-- 一个 SQL 语句：子查询
SELECT * FROM emp WHERE sal = (SELECT MIN(sal) FROM emp);
-- 子查询：就是在查询语句中的某个子句中的 SELECT 查询

-- 在语法上，子查询是可以放在：
-- 1. WHERE 子句
-- 2. HAVING 子句
-- 3. FROM 子句

-- 子查询放在 WHERE 子句中
-- 需求：查询出基本工资比 ALLEN 低的全部雇员信息
-- 1. 查询 ALLEN 雇员的工资
SELECT sal FROM emp WHERE ename = 'ALLEN';
-- 2. 查询工资小于 1600 的雇员
SELECT * FROM emp WHERE sal < (SELECT sal FROM emp WHERE ename = 'ALLEN');

-- 需求：查询基本工资高于公司平均薪金的全部雇员信息
-- 1. 查询公司平均薪金
SELECT AVG(sal) FROM emp;
-- 2. 查询基本工资高于公司平均薪金的全部雇员信息
SELECT * FROM emp WHERE sal > (SELECT AVG(sal) FROM emp);

-- 需求：查询出与 ALLEN 从事同一工作，并且基本工资高于雇员编号为 7521 的全部雇员信息
-- 1. 查询 ALLEN 从事的工作
SELECT job FROM emp WHERE ename = 'ALLEN';
-- 2. 雇员编号为 7521 的薪金
SELECT sal FROM emp WHERE empno = 7521;
-- 3. 查询出与 ALLEN 从事同一工作，并且基本工资高于雇员编号为 7521 的全部雇员信息
SELECT * FROM emp
WHERE job = (SELECT job FROM emp WHERE ename = 'ALLEN')
AND sal > (SELECT sal FROM emp WHERE empno = 7521);

-- 到现在为止，子查询返回的值都是一行一列，一个值，= > < >= ... 来进行过滤数据
-- 子查询也可以返回一行多列的数据

-- 需求：查询与 SCOTT 从事同一工作且工资相同的雇员信息
-- 1. 查询 SCOTT 从事的工作和工资
SELECT job, sal FROM emp WHERE ename = 'SCOTT';
-- 2. 查询与 SCOTT 从事同一工作且工资相同的雇员信息
SELECT * FROM emp WHERE (job, sal) = (SELECT job, sal FROM emp WHERE ename = 'SCOTT');
-- 3. 过滤掉本人
SELECT * FROM emp
WHERE (job, sal) = (SELECT job, sal FROM emp WHERE ename = 'SCOTT')
AND ename != 'SCOTT';

-- 需求：查询与雇员 7566 从事同一工作且领导相同的全部雇员信息
-- 1. 查询 7566 从事的工作和领导
SELECT job, mgr FROM emp WHERE empno = 7566;
-- 2. 查询与雇员 7566 从事同一工作且领导相同的全部雇员信息
SELECT * FROM emp
WHERE (job, mgr) = (SELECT job, mgr FROM emp WHERE empno = 7566)
AND empno <> 7566;

-- 需求：查询与 ALLEN 从事同一工作且在同一年雇佣的全部雇员信息(包括 ALLEN)
-- 1. 查询 ALLEN 从事的工作和雇佣的年份
SELECT job, YEAR(hiredate) FROM emp WHERE ename = 'ALLEN';
-- 2. 查询与 ALLEN 从事同一工作且在同一年雇佣的全部雇员信息(包括 ALLEN)
SELECT * FROM emp
WHERE (job, YEAR(hiredate)) = (SELECT job, YEAR(hiredate) FROM emp WHERE ename = 'ALLEN');

-- WHERE 子句中的子查询可以返回：单行单列、单行多列
-- 子查询还可以返回多行单列的数据

-- 需求：查询出与每一个部门中最低工资相同的全部雇员信息
-- 1. 查询出每一个部门中最低工资
SELECT MIN(sal) FROM emp GROUP BY deptno;
-- 2. 查询出与每一个部门中最低工资相同的全部雇员信息
SELECT * FROM emp WHERE sal IN(SELECT MIN(sal) FROM emp GROUP BY deptno);

-- ANY 关键字
-- =ANY ：等于其中的任意一个就符合条件
SELECT * FROM emp WHERE sal = ANY(SELECT MIN(sal) FROM emp GROUP BY deptno);

-- 需求：查询出与每一个部门中最低工资不相同的全部雇员信息
SELECT * FROM emp
WHERE sal NOT IN(SELECT MIN(sal) FROM emp GROUP BY deptno);

-- ALL 关键词
-- <>ALL : 不等于所有值就符合条件
SELECT * FROM emp
WHERE sal <> ALL(SELECT MIN(sal) FROM emp GROUP BY deptno);

-- 查询薪资大于任何一个经理薪资的员工信息
-- 1. 查询所有的经理的薪资
SELECT sal FROM emp WHERE job = 'MANAGER';
-- 2. 查询薪资大于任何一个经理薪资的员工信息
SELECT * FROM emp WHERE sal > ANY(SELECT sal FROM emp WHERE job = 'MANAGER');

-- 查询薪资大于全部经理薪资的员工信息
SELECT * FROM emp WHERE sal > ALL(SELECT sal FROM emp WHERE job = 'MANAGER');

-- 查询薪资小于任何一个经理薪资的员工信息
SELECT * FROM emp WHERE sal < ANY(SELECT sal FROM emp WHERE job = 'MANAGER');

-- 查询薪资小于全部经理薪资的员工信息
SELECT * FROM emp WHERE sal < ALL(SELECT sal FROM emp WHERE job = 'MANAGER');