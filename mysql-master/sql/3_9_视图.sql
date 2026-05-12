-- 视图（view）
-- 创建一个视图
CREATE VIEW 视图名称 AS 子查询;

CREATE VIEW emp_statistic_info_view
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

-- 视图只能用于查询，只能出现在 FROM 子句中
-- 简化用户的查询操作
SELECT * FROM emp_statistic_info_view;


