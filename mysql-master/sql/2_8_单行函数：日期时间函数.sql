-- 查询当前的时间
-- CURDATE 年、月、日、时分秒，不包含毫秒
SELECT CURRENT_DATE FROM dual;
SELECT CURRENT_TIME FROM dual;
SELECT CURRENT_TIMESTAMP FROM dual;
SELECT NOW() FROM dual;

-- 日期是可以相加减
-- DATE_ADD 日期相加
SELECT DATE_ADD(CURRENT_DATE, INTERVAL 3 DAY) three_days_later;
-- DATE_SUB 日期相减
SELECT DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY) three_days_before;
SELECT DATE_ADD('2018-05-01',INTERVAL 1 DAY);
SELECT DATE_ADD('2018-05-01',INTERVAL 1 YEAR);
SELECT DATE_ADD('2018-05-01',INTERVAL 1 MONTH);
SELECT DATE_ADD('2020-12-31 23:59:59', INTERVAL 1 SECOND);
SELECT DATE_ADD('2100-12-31 23:59:59', INTERVAL '1:1' MINUTE_SECOND);
SELECT DATE_SUB('2025-01-01 00:00:00', INTERVAL '1 1:1:1' DAY_SECOND);
SELECT DATE_ADD('1900-01-01 00:00:00', INTERVAL '-1 10' DAY_HOUR);

-- 需求：查询显示所有雇员在被雇佣三个月之后的日期
SELECT emp.*, DATE_ADD(hiredate, INTERVAL 3 MONTH) three_month_later FROM emp;

-- 需求：查询出每个雇员到今天为止的雇佣天数
-- '1970-01-01 00:00:00' UTC
-- TO_DAYS(日期) - TO_DAYS(日期) = 天数
-- DATEDIFF(日期, 日期) = 天数
SELECT
    CURRENT_DATE,
    hiredate,
    TO_DAYS(CURRENT_DATE) - TO_DAYS(hiredate) days,
    DATEDIFF(CURRENT_DATE, hiredate) days
FROM emp;

-- TIMESTAMPDIFF 函数
-- TIMESTAMPDIFF(unit,datetime_expr1,datetime_expr2)：求两个指定日期之间的差
-- unit：MICROSECOND (microseconds), SECOND, MINUTE, HOUR, DAY, WEEK, MONTH, QUARTER, or YEAR.
-- 需求：查询出每个雇员的编号、姓名、雇佣日期、雇佣的月数及年份数
SELECT
    empno, ename, hiredate,
    -- 雇佣的月数
    TIMESTAMPDIFF(MONTH, hiredate, CURRENT_DATE) hire_months,
    -- 雇佣的年份数
    TIMESTAMPDIFF(YEAR, hiredate, CURRENT_DATE) hire_years
FROM emp;

-- 查询当前月份的最后一天的日期
-- LAST_DAY(日期 | 日期列) ： 指定的日期所在的月份的最后一天日期
SELECT LAST_DAY(CURRENT_DATE) FROM dual;
-- 需求：查询所有是在其雇佣所在月的倒数第三天被公司雇佣的完整雇员信息
-- 雇佣日期所在月的倒数第三天的日期等于所在月的最后一天减掉 2
SELECT * FROM emp WHERE hiredate = DATE_SUB(LAST_DAY(hiredate), INTERVAL 2 DAY);

-- 提取一个日期中的年、月、日、时、分、秒、星期
SELECT
    CURRENT_DATE,
    YEAR(CURRENT_DATE) year_,
    MONTH(CURRENT_DATE) month_,
    DAY(CURRENT_DATE) day_,
    CURRENT_TIMESTAMP,
    HOUR(CURRENT_TIMESTAMP) h,
    MINUTE(CURRENT_TIMESTAMP) m,
    SECOND(CURRENT_TIMESTAMP) s,
    WEEK(CURRENT_TIMESTAMP) w
FROM dual;

-- 需求：查询每个雇员雇佣日期的年、月、日
SELECT
    hiredate,
    YEAR(hiredate),
    MONTH(hiredate),
    DAY(hiredate)
FROM emp;