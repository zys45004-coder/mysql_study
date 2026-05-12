
-- 分组聚合
-- 需求：查询每个部门的人数
-- 通过 GROUP BY 子句来进行分组
SELECT deptno, COUNT(*) FROM emp GROUP BY deptno;

-- 需求：查询每个部门的最高工资、最低工资
SELECT deptno, MAX(sal), MIN(sal)
FROM emp GROUP BY deptno;

-- 需求：查询每种职位的最低工资、最高工资
SELECT job, MAX(sal), MIN(sal)
FROM emp GROUP BY job;

-- 分组聚合的要求：
-- 1. 如果没有分组的话，在 SELECT 子句后面不能同时出现字段和聚合函数
SELECT job, MAX(sal), MIN(sal) FROM emp;
-- 2. 有分组的情况下，在 SELECT 子句后面不能出现分组字段之外的字段
SELECT deptno, job, MAX(sal), MIN(sal)
FROM emp GROUP BY deptno, job;

-- GROUP BY 后面可以跟若干个分组字段
-- 需求：查询所有相同部门名称相同职位的最高薪资
-- 1. 需要查询的表
--    部门名称 ：dept
--    职位、薪资 ：emp
-- 2. 关联条件：emp.deptno = dept.deptno
SELECT
    d.dname,
    e.job,
    MAX(e.sal)
FROM emp e JOIN dept d USING(deptno)
GROUP BY d.dname, e.job;

SELECT
    d.dname,
    e.job,
    e.sal
FROM emp e JOIN dept d USING(deptno)
ORDER BY d.dname, e.job;

-- 需求：查询每个部门的名称、部门人数、部门平均工资、平均服务年限
-- 1. 确定需要查询的表
--    部门的名称 ：dept
--    部门人数、部门平均工资、平均服务年限 : emp
-- 2. 确定关联条件：emp.deptno = dept.deptno
SELECT
    d.dname,
    COUNT(e.empno),
    IFNULL(TRUNCATE(AVG(e.sal), 2), 0) avg_sal,
    IFNULL(TRUNCATE(AVG(TIMESTAMPDIFF(YEAR, e.hiredate, CURRENT_DATE)), 2), 0) avg_hireyears
FROM emp e RIGHT JOIN dept d USING(deptno)
GROUP BY d.dname;

-- 需求：查询公司各个工资等级雇员的数量、平均工资
-- 1. 需要查询的表：
--    工资等级 ： salgrade
--    雇员的数量、平均工资 : emp
-- 2. 关联条件：emp.sal BETWEEN salgrade.losal AND salgrade.hisal
SELECT
    s.grade,
    COUNT(e.empno) cnt,
    TRUNCATE(AVG(e.sal), 2) avg_sal
FROM emp e JOIN salgrade s ON e.sal BETWEEN s.losal AND s.hisal
GROUP BY s.grade;

-- 需求：统计出领取奖金与不领取奖金的雇员的平均工资、平均雇佣年限、雇员人数
-- 需要查询的表：
--    平均工资、平均雇佣年限、雇员人数 ： emp
-- comm IS NULL --> 不领取奖金的雇员
-- comm IS NOT NULL --> 领取奖金的雇员
SELECT
    '不领取奖金' chinese_desc,
    TRUNCATE(AVG(sal), 2) avg_sal,
    TRUNCATE(AVG(TIMESTAMPDIFF(YEAR, hiredate, CURRENT_DATE)), 2) avg_hireyears,
    COUNT(*)
FROM emp
WHERE comm IS NULL
UNION
SELECT
    '领取奖金' chinese_desc,
    TRUNCATE(AVG(sal), 2) avg_sal,
    TRUNCATE(AVG(TIMESTAMPDIFF(YEAR, hiredate, CURRENT_DATE)), 2) avg_hireyears,
    COUNT(*)
FROM emp
WHERE comm IS NOT NULL;
