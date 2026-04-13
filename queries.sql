
CREATE TABLE ecommerce (
    ID INT PRIMARY KEY,
    Warehouse_block VARCHAR(5),
    Mode_of_Shipment VARCHAR(20),
    Customer_care_calls INT,
    Customer_rating INT,
    Cost_of_the_Product INT,
    Prior_purchases INT,
    Product_importance VARCHAR(10),
    Gender VARCHAR(2),
    Discount_offered INT,
    Weight_in_gms INT,
    Reached_on_Time INT
);
INSERT INTO ecommerce VALUES
(1,'D','Flight',4,2,177,3,'low','F',44,1233,1),
(2,'F','Flight',4,5,216,2,'low','M',59,3088,1),
(3,'A','Ship',2,3,183,4,'medium','F',48,3374,1),
(4,'B','Road',3,1,176,3,'high','M',10,1177,0),
(5,'C','Ship',5,4,184,5,'low','F',46,2484,1);

SELECT * FROM ecommerce;

SELECT * 
FROM ecommerce
WHERE Cost_of_the_Product > 180;

SELECT * 
FROM ecommerce
ORDER BY Cost_of_the_Product DESC;

SELECT Mode_of_Shipment, SUM(Cost_of_the_Product) AS total_cost
FROM ecommerce
GROUP BY Mode_of_Shipment;

SELECT Product_importance, COUNT(*) AS total_products
FROM ecommerce
GROUP BY Product_importance;

SELECT AVG(Cost_of_the_Product) AS avg_revenue
FROM ecommerce;

SELECT *
FROM ecommerce
WHERE Cost_of_the_Product > (
    SELECT AVG(Cost_of_the_Product) FROM ecommerce
);

SELECT e1.ID, e1.Mode_of_Shipment, e2.Customer_rating
FROM ecommerce e1
INNER JOIN ecommerce e2
ON e1.ID = e2.ID;

CREATE VIEW shipment_summary AS
SELECT Mode_of_Shipment, COUNT(*) AS total_orders
FROM ecommerce
GROUP BY Mode_of_Shipment;
SELECT * FROM shipment_summary;

SELECT IFNULL(Customer_rating, 0)
FROM ecommerce;