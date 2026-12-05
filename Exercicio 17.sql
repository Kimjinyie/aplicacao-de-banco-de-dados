USE DB_T05429_PEDRO_KLEIZ;

#EXERCICIO 1
SELECT p.level_name, AVG(s.amount) AS media_vendas 
FROM NEQ_SALES s
JOIN NEQ_PERFORMANCE_LEVELS p
ON s.amount BETWEEN p.min_value AND p.max_value
GROUP BY p.level_name
HAVING AVG(s.amount) > 1000;


#EXERCICIO 2
SELECT g.grade, COUNT(e.id) AS total_funcionarios
FROM NEQ_EMPLOYEES e
JOIN NEQ_SALARY_GRADES g
ON e.salary BETWEEN g.min_salary AND g.max_salary
GROUP BY g.grade
HAVING COUNT(e.id) > 5;


#EXERCICIO 3
SELECT r.level_name, SUM(c.score) AS total_score
FROM NEQ_CLIENTS c
JOIN NEQ_CREDIT_RISKS r
ON c.score BETWEEN r.min_value AND r.max_value
GROUP BY r.level_name
HAVING SUM(c.score) > 1000;

SELECT * FROM NEQ_CLIENTS;
SELECT * FROM NEQ_CREDIT_RISKS;


#EXERCICIO 4-------------------------------
SELECT p.name, p.price, pr_category AS product_category
FROM NEQ_PRICE_RANGES pr
JOIN NEQ_PRODUCTS p
ON p.price BETWEEN pr.min_price AND pr.max_price
GROUP BY p.name


SELECT * FROM NEQ_PRODUCTS;
SELECT * FROM NEQ_PRICE_RANGES;---------------------------------


#EXERCICIO 5
SELECT c.name, SUM(c.points) AS cliente_fidelity, 
FROM NEQ_LOYALTY_LEVELS l
JOIN NEQ_CUSTOMERS c
ON c.points BETWEEN l.min_price AND l.max_price
GROUP BY p.name


SELECT * FROM NEQ_CUSTOMERS;
SELECT * FROM NEQ_LOYALTY_LEVELS;