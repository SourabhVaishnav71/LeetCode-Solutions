# Write your MySQL query statement below
SELECT Product.product_name,Sales.year,Sales.price
FROM Product JOIN Sales using(product_id)
ORDER BY Sales.year desc;