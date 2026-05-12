-- 字符串、日期、数值之间的转换

-- 字符串和日期之间的转换
-- DATE_FORMAT ：日期转成字符串
-- STR_TO_DATE ：字符串转成日期类型的数据

-- DATE_FORMAT(日期 | 日期字段, 一定的格式)
SELECT
    CURRENT_TIMESTAMP,
    DATE_FORMAT(CURRENT_TIMESTAMP, '%Y/%m/%d') d1,
    DATE_FORMAT(CURRENT_TIMESTAMP, '%Y/%m/%d %H:%i:%s') d2
FROM dual;

-- 需求：查询出所有 2 月份雇佣的雇员信息
SELECT * FROM emp WHERE MONTH(hiredate) = 2;
SELECT * FROM emp WHERE DATE_FORMAT(hiredate, '%m') = '02';
SELECT * FROM emp WHERE DATE_FORMAT(hiredate, '%m') = 2;

-- 需求：将每个雇员的雇佣日期进行格式化显示，
-- 要求所有的雇佣日期可以按照 年/月/日 的形式显示，雇佣的年、月、日也拆开分别显示
SELECT
    hiredate,
    DATE_FORMAT(hiredate, '%Y/%m/%d'),
    DATE_FORMAT(hiredate, '%Y') year_,
    DATE_FORMAT(hiredate, '%m') month_,
    DATE_FORMAT(hiredate, '%d') day_
FROM emp;

-- STR_TO_DATE(字符串日期，对应的日期格式)：将字符串转成日期
-- 2019-08-08 12:23:23
SELECT STR_TO_DATE('2019-08-08 12:23:23', '%Y-%m-%d %H:%i:%s');

-- 日期时间和数值之间的转换
-- UNIX_TIMESTAMP([date])：
-- 将日期时间转成数值
-- it returns a Unix timestamp representing seconds since '1970-01-01 00:00:00' UTC.
SELECT
    hiredate,
    UNIX_TIMESTAMP(hiredate)
FROM emp;
SELECT UNIX_TIMESTAMP();

-- 数值 ---> 时间
-- 1662449903  --> 时间类型
-- FROM_UNIXTIME(unix_timestamp[,format])
-- Returns a representation of unix_timestamp as a datetime or character string value.
SELECT FROM_UNIXTIME(1662449903);
SELECT FROM_UNIXTIME(1447430881, '%Y %m %d %H:%i:%s');

-- 字符串和数值之间的转换
-- CAST(expr AS type)
SELECT CAST(150 AS CHAR);

-- 'Hello World'  437
SELECT CONCAT('Hello World', CAST(437 AS CHAR));

SELECT CAST('2000-01-01' AS DATE);