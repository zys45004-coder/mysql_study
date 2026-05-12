-- 需求：查询所有薪资高于公司平均薪资的员工编号、姓名、基本工资、职位、雇佣日期，
-- 以及所在部门名称、位置，上级领导姓名，公司的工资等级，
-- 所在部门的人数，所在部门平均工资，所在部门平均服务年限

-- 步骤一：查询公司平均薪资
SELECT AVG(sal) FROM emp;
-- 步骤二：查询所有薪资高于公司平均薪资的员工编号、姓名、基本工资、职位、雇佣日期
SELECT
 e.empno, e.ename, e.sal, e.job, e.hiredate
FROM emp e
WHERE e.sal > (SELECT AVG(sal) FROM emp);
-- 步骤三：关联 dept ，所在部门名称、部门位置
SELECT
 e.empno, e.ename, e.sal, e.job, e.hiredate,
 d.dname, d.loc
FROM emp e JOIN dept d USING(deptno)
WHERE e.sal > (SELECT AVG(sal) FROM emp);
-- 步骤四：关联 emp , 查询上级领导姓名
SELECT
 e.empno, e.ename, e.sal, e.job, e.hiredate,
 d.dname, d.loc,
 m.ename mgr_name
FROM emp e JOIN dept d USING(deptno)
LEFT JOIN emp m ON e.mgr = m.empno
WHERE e.sal > (SELECT AVG(sal) FROM emp);

-- 步骤五：关联 salgrade , 查询公司的工资等级
SELECT
 e.empno, e.ename, e.sal, e.job, e.hiredate,
 d.dname, d.loc,
 m.ename mgr_name,
 s.grade
FROM emp e JOIN dept d USING(deptno)
LEFT JOIN emp m ON e.mgr = m.empno
JOIN salgrade s ON e.sal BETWEEN s.losal AND s.hisal
WHERE e.sal > (SELECT AVG(sal) FROM emp);

-- 步骤六：查询每个部门的人数，每个部门平均工资，每个部门平均服务年限
SELECT
   deptno,
   COUNT(empno) cnt,
   ROUND(AVG(sal), 2) avg_sal,
   ROUND(AVG(TIMESTAMPDIFF(YEAR, hiredate, CURRENT_DATE)), 2) avg_hireyears
FROM emp
GROUP BY deptno;

-- 步骤七：在 FROM 子句中来整合所在部门的人数，所在部门平均工资，所在部门平均服务年限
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

-- 我们可以使用 WITH 子句独立的定义一个子查询
WITH dept_agg AS(
    SELECT
        deptno,
        COUNT(empno) cnt,
        ROUND(AVG(sal), 2) avg_sal,
        ROUND(AVG(TIMESTAMPDIFF(YEAR, hiredate, CURRENT_DATE)), 2) avg_hireyears
    FROM emp
    GROUP BY deptno
)
SELECT
 e.empno, e.ename, e.sal, e.job, e.hiredate,
 d.dname, d.loc,
 m.ename mgr_name,
 s.grade,
 temp.cnt, temp.avg_sal, temp.avg_hireyears
FROM emp e JOIN dept d USING(deptno)
LEFT JOIN emp m ON e.mgr = m.empno
JOIN salgrade s ON e.sal BETWEEN s.losal AND s.hisal
JOIN dept_agg temp ON e.deptno = temp.deptno
WHERE e.sal > (SELECT AVG(sal) FROM emp);