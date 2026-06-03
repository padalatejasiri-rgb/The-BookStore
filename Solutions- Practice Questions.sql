use jfs52;

SELECT *
FROM Books
WHERE price < 300;

SELECT email
FROM Customers1
WHERE name = 'Vihaan Reddy';

SELECT *
FROM Books
WHERE genre_id = 1;

SELECT author_name
FROM Authors
ORDER BY author_name;

SELECT COUNT(*) AS Mumbai_Customers
FROM Customers1
WHERE city = 'Mumbai';

SELECT *
FROM Books
ORDER BY price DESC
LIMIT 1;

SELECT b.title,
       a.author_name
FROM Books b
JOIN Authors a
ON b.author_id = a.author_id;

SELECT c.name,
       SUM(od.quantity_ordered * od.price_at_time_of_order) AS Total_Spent
FROM Customers1 c
JOIN Orders1 o
ON c.customer_id = o.customer_id
JOIN Order_Details od
ON o.order_id = od.order_id
WHERE c.name = 'Aarav Sharma'
GROUP BY c.name;

SELECT g.genre_name,
       SUM(b.stock_quantity) AS Total_Stock
FROM Genres g
JOIN Books b
ON g.genre_id = b.genre_id
GROUP BY g.genre_name
ORDER BY Total_Stock DESC
LIMIT 1;

SELECT *
FROM Orders1
WHERE order_date BETWEEN '2023-05-01' AND '2023-05-31';

SELECT b.title
FROM Books b
LEFT JOIN Order_Details od
ON b.book_id = od.book_id
WHERE od.book_id IS NULL;

SELECT a.author_name,
       SUM(od.quantity_ordered) AS Total_Books_Sold
FROM Authors a
JOIN Books b
ON a.author_id = b.author_id
JOIN Order_Details od
ON b.book_id = od.book_id
GROUP BY a.author_name;

SELECT c.name,
       COUNT(o.order_id) AS Total_Orders
FROM Customers1 c
JOIN Orders1 o
ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY Total_Orders DESC
LIMIT 1;

SELECT a.author_name,
       AVG(b.price) AS Average_Price
FROM Authors a
JOIN Books b
ON a.author_id = b.author_id
GROUP BY a.author_name
HAVING AVG(b.price) > 300;

SELECT b.title,
       SUM(od.quantity_ordered) AS Total_Sold
FROM Books b
JOIN Order_Details od
ON b.book_id = od.book_id
GROUP BY b.title
ORDER BY Total_Sold DESC
LIMIT 1;

SELECT c.name
FROM Customers1 c
JOIN Orders1 o
ON c.customer_id = o.customer_id
JOIN Order_Details od
ON o.order_id = od.order_id
JOIN Books b
ON od.book_id = b.book_id
WHERE b.title IN ('Malgudi Days', 'Five Point Someone')
GROUP BY c.name
HAVING COUNT(DISTINCT b.title) = 2;

SELECT c.name
FROM Customers1 c
LEFT JOIN Orders1 o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING MAX(o.order_date) < DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
    OR MAX(o.order_date) IS NULL;
    
    SELECT g.genre_name,
       SUM(od.quantity_ordered * od.price_at_time_of_order) AS Revenue
FROM Genres g
JOIN Books b
ON g.genre_id = b.genre_id
JOIN Order_Details od
ON b.book_id = od.book_id
WHERE g.genre_name = 'Fiction'
GROUP BY g.genre_name;