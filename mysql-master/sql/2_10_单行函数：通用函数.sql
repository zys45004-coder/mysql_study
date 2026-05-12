-- 5. 通用函数：数据库特有的一些函数
-- 比如 IFNULL、CASE...WHEN

-- IFNULL(表达式，默认值)：如果表达式不为 null 的话，那么返回表达式的值，否则返回默认值
SELECT IFNULL(null, 0);
SELECT IFNULL(4, 0);

-- 需求：要求查询每个雇员的编号、姓名、职位、雇佣日期、年薪
-- 和 null 进行计算结果就是 null
SELECT
    empno, ename, job, hiredate, sal, comm,
    sal * 12 + IFNULL(comm, 0) year_sal
FROM emp;

-- IF(表达式1, 表达式2，表达式3)
-- 如果表达式 1 为 true 的话，那么返回表达式 2 的值
-- 否则返回表达式 3 的值
SELECT
    empno, ename, job, hiredate, sal, comm,
    IF(comm IS NOT NULL, sal * 12 + comm, sal * 12) year_sal
FROM emp;

-- CASE ... WHEN
-- if...else
-- if ... else if ... else if ....else
-- 需求：查询每个雇员的基本信息，要求，工作使用中文来替换
-- 如果 job 是 CLERK 那么就换成业务员，
-- 如果 job 是 SALESMAN 那么就换成销售人员，
-- 如果 job 是 MANAGER 那么就换成经理，
-- 如果 job 是 ANALYST 那么就换成分析员，
-- 如果 job 是 PRESIDENT 那么就换成总裁

SELECT
    job,
    CASE job
        WHEN 'CLERK' THEN '业务员'
        WHEN 'SALESMAN' THEN '销售人员'
        WHEN 'MANAGER' THEN '经理'
        WHEN 'ANALYST' THEN '分析员'
        WHEN 'PRESIDENT' THEN '总裁'
        ELSE '职员'
    END ch_job
FROM emp;

-- 需求：显示每个雇员的姓名、工资、职位，同时显示新的工资，
-- 新工资的标准为业务员增长 10%，销售人员增长 20%，经理增长 30%，其他职位的人增长 50%
-- 等值查询
SELECT
    ename, sal, job,
    CASE job
        WHEN 'CLERK' THEN sal * 1.1
        WHEN 'SALESMAN' THEN sal * 1.2
        WHEN 'MANAGER' THEN sal * 1.3
        ELSE sal * 1.5
    END new_sal
FROM emp;

-- 需求：查询雇员的姓名、工资、工资的等级
-- 工资的等级是：
-- 大于 0 元且小于等于 1500 的话就是 level1
-- 大于 1500 元且小于等于 2500 的话就是 level2
-- 大于 2500 元且小于等于 4500 的话就是 level3
-- 其他的则是 level4

-- 范围判断
SELECT
    ename, sal,
    CASE
        WHEN sal > 0 AND sal <= 1500 THEN 'level1'
        WHEN sal > 1500 AND sal <= 2500 THEN 'level2'
        WHEN sal > 2500 AND sal <= 4500 THEN 'level3'
        ELSE 'level4'
    END sal_level
FROM emp;