-- 数值函数
-- ROUND(列 | 数值[ 小数位])：四舍五入的方式保留指定的小数位
SELECT
    empno,
    ename,
    sal * 12 year_salary,
    sal / 30 day_salary,
    ROUND(sal / 30, 2) round_day_salary
FROM emp;

-- ROUND 的小数位可以是负数
SELECT
    ROUND(789.659, 2), -- 789.66
    ROUND(789.659), -- 790
    ROUND(789.659, -1)  -- 790
FROM dual;

-- TRUNCATE(列 | 数值，小数位数)：不是使用四舍五入的方式保留指定的小数位
SELECT
    TRUNCATE(789.659, 2),
    TRUNCATE(789.659, 0),
    TRUNCATE(789.659, -1)
FROM dual;