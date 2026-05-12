-- HIVING 子句：用来对分组之后的数据进行过滤的子句
-- 需求： 查询部门人数超过 5 个人的部门
SELECT deptno, COUNT(empno)
FROM emp
GROUP BY deptno
HAVING COUNT(empno) > 5;

-- 需求： 查询出所有平均工资大于 2000 元的职位信息、平均工资、雇佣人数
SELECT
    job,
    ROUND(AVG(sal), 2) avg_salary,
    COUNT(*) cnt
FROM emp
GROUP BY job
HAVING AVG(sal) > 2000;

-- 需求：查询至少有 3 个员工的所有部门编号、名称，
-- 并统计这些部门的平均工资、最低工资、最高工资
-- dept 和 emp
SELECT
    d.deptno,
    d.dname,
    ROUND(AVG(e.sal), 2) avg_salary,
    MIN(e.sal),
    MAX(e.sal)
FROM emp e JOIN dept d USING(deptno)
GROUP BY d.deptno, d.dname
HAVING COUNT(e.empno) > 3;

-- 需求：查询非销售人员工作名称以及从事同一工作雇员的月工资的总和，
-- 并且要满足从事同一工作的雇员的月工资合计大于 5000 元，返回结果按月工资的合计升序排列
-- emp
-- 步骤一：查询非销售人员
SELECT * FROM emp WHERE job != 'SALESMAN';
-- 步骤二：从事同一工作雇员的月工资的总和
SELECT
    job,
    SUM(sal) sum_sal
FROM emp
WHERE job != 'SALESMAN'
GROUP BY job;
-- 步骤三：满足从事同一工作的雇员的月工资合计大于 5000 元
SELECT
    job,
    SUM(sal) sum_sal
FROM emp
WHERE job != 'SALESMAN'
GROUP BY job
HAVING SUM(sal) > 5000;

-- 步骤四：返回结果按月工资的合计升序排列
SELECT
    job,
    SUM(sal) sum_sal
FROM emp
WHERE job != 'SALESMAN'
GROUP BY job
HAVING SUM(sal) > 5000
ORDER BY sum_sal;

-- 查询 SQL 的语法(SQL 1999)
SELECT [DISTINCT] * | 字段名 [[AS] 别名], 字段名 [[AS] 别名],......
[FROM 表名 [别名]]
[[INNER] JOIN 表名 [别名] USING(关联字段)]
[[INNER] JOIN 表名 [别名] ON 关联条件]
[LEFT | RIGHT | FULL [OUTER] JOIN 表名 [别名] ON(关联条件)]
[WHERE 条件1 AND | OR 条件2.....]
[GROUP BY 字段名, 字段名....]
[HAVING 过滤条件]
[ORDER BY 字段名 [DESC | ASC], 字段名 [DESC | ASC], ....]

-- 查询 SQL 中子句的执行顺序：
-- 1. 先执行 FROM 子句：确定需要查询的表
-- 2. 再执行 WHERE 子句：过滤掉不符合条件的数据记录
-- 3. 再执行 GROUP BY 子句：对数据按照指定字段进行分组
-- 4. 再执行 HAVING 子句：对分组之后的数据进行过滤
-- 5. 再执行 SELECT 子句：查询出指定的字段(分组的字段、对某个字段应用的聚合函数)的值
-- 6. 最后执行 ORDER BY 子句：对查询出来的结果进行排序