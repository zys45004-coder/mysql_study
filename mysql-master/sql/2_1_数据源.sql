-- 部门表
DROP TABLE IF EXISTS dept;
CREATE TABLE dept(
    deptno SMALLINT UNSIGNED PRIMARY KEY,
    dname VARCHAR(14) NOT NULL,
    loc VARCHAR(13)
);

-- 财务部门
INSERT INTO dept (deptno, dname, loc)
VALUES (10, 'ACCOUNTING', 'NEW YORK');
-- 调研部门
INSERT INTO dept (deptno, dname, loc)
VALUES (20, 'RESEARCH', 'DALLAS');
-- 销售部门
INSERT INTO dept (deptno, dname, loc)
VALUES (30, 'SALES', 'CHICAGO');
-- 运营部门
INSERT INTO dept (deptno, dname, loc)
VALUES (40, 'OPERATIONS', 'BOSTON');

-- 员工表
DROP TABLE IF EXISTS emp;
CREATE TABLE emp(
    empno INT UNSIGNED PRIMARY KEY,
    ename VARCHAR(10) NOT NULL,
    job VARCHAR(9),
    mgr INT UNSIGNED,
    hiredate DATE,
    sal FLOAT(7, 2),
    comm FLOAT(7, 2),
    deptno SMALLINT UNSIGNED
);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800.00, null, 20);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600.00, 300.00, 30);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7521, 'WARD', 'SALESMAN', 7698, '1981-02-22', 1250.00, 500.00, 30);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975.00, null, 20);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250.00, 1400.00, 30);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850.00, null, 30);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450.00, null, 10);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000.00, null, 20);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7839, 'KING', 'PRESIDENT', null, '1981-11-17', 5000.00, null, 10);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500.00, 0.00, 30);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100.00, null, 20);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950.00, null, 30);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000.00, null, 20);

INSERT INTO emp (empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES (7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300.00, null, 10);

-- 薪资等级表
DROP TABLE IF EXISTS salgrade;
CREATE TABLE salgrade(
    grade SMALLINT UNSIGNED,
    losal INT UNSIGNED,
    hisal INT UNSIGNED
);

INSERT INTO salgrade (grade, losal, hisal)
VALUES (1, 700, 1200);

INSERT INTO salgrade (grade, losal, hisal)
VALUES (2, 1201, 1400);

INSERT INTO salgrade (grade, losal, hisal)
VALUES (3, 1401, 2000);

insert into salgrade (grade, losal, hisal)
values (4, 2001, 3000);

insert into salgrade (grade, losal, hisal)
values (5, 3001, 9999);