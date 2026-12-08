show database;
select start from supply chain data;
SHOW DATABASES;
USE project_supply_chain_data;
SHOW TABLES;
SELECT * FROM sullpy_chain_data;
USE project_supply_chain_data;
SHOW TABLES;
SELECT * FROM Supplier_Performance ;
select # from project_supply_chain_data;

SHOW DATABASES;
USE project_supply_chain_data;
SHOW TABLES;

SELECT * 
FROM your_table_name;

USE project_supply_chain_data;

DESCRIBE supply_chain_data;

SELECT COUNT(*) 
FROM supply_chain_data;
SELECT *
FROM supply_chain_data
LIMIT 10;

DESCRIBE supply_chain_data;

SELECT COUNT(*) FROM supply_chain_data;

SELECT COUNT(*)
FROM supply_chain_data;

SELECT *
FROM supply_chain_data;
-- -----------------------
SELECT COUNT(*) AS Total_Records
FROM supply_chain_data;
SHOW DATABASES;

USE project_supply_chain_data;

SHOW TABLES;
DESCRIBE your_table_name;

-- -------Total Records----------------------
SELECT COUNT(*) AS Total_Records
FROM supply_chain_data;

-- ---------Product category performance----------------
SELECT
    `Product type`,
    COUNT(DISTINCT SKU) AS Total_SKUs,
    SUM(`Number of products sold`) AS Total_Units_Sold,
    SUM(`Revenue generated`) AS Total_Revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;

-- -----------Product-wise inventory---------------------
SELECT
    `Product type`,
    AVG(`Stock levels`) AS Average_Stock,
    AVG(Availability) AS Average_Availability
FROM supply_chain_data
GROUP BY `Product type`;

-- ---------Lead time analysis--------
SELECT
    `Product type`,
    AVG(`Lead times`) AS Average_Lead_Time,
    AVG(`Shipping times`) AS Average_Shipping_Time,
    AVG(`Manufacturing lead time`) AS Average_Manufacturing_Time
FROM supply_chain_data
GROUP BY `Product type`;

-- --------Inspection results---------------

SELECT
    `Inspection results`,
    COUNT(*) AS Total_Products
FROM supply_chain_data
GROUP BY `Inspection results`;

-- --------Transportation analysis------------------
SELECT
    `Transportation modes`,
    COUNT(*) AS Total_Products,
    AVG(`Shipping costs`) AS Average_Shipping_Cost,
    SUM(Costs) AS Total_Transportation_Cost
FROM supply_chain_data
GROUP BY `Transportation modes`;

-- ---------Supplier performance--------------
SELECT
    `Supplier name`,
    COUNT(*) AS Total_SKUs,
    AVG(`Manufacturing costs`) AS Average_Manufacturing_Cost,
    AVG(`Defect rates`) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Defect_Rate DESC;

