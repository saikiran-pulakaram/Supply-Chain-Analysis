show databases;
show tables;

-- Finding the total number of records in the Supplier Performance table

SELECT COUNT(*) AS total_records
FROM Supplier_Performance;

-- Finding the total number of records in the Supply Chain Data table

SELECT COUNT(*) AS total_records
FROM supply_chain_data;

-- Displaying the column names and data types of the Supplier Performance table

DESCRIBE Supplier_Performance;
-- Displaying the column names and data types of the Supply Chain Data table

DESCRIBE supply_chain_data;


-- Finding the total number of columns in the Supplier Performance table

SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'project_supply_chain_data'
AND TABLE_NAME = 'Supplier_Performance';


-- Finding the total number of columns in the Supply Chain Data table

SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'project_supply_chain_data'
AND TABLE_NAME = 'supply_chain_data';


-- Finding NULL values in all columns of the Supplier Performance table

SELECT
    SUM(Supplier_Name IS NULL) AS Supplier_Name_Null,
    SUM(Cost_per_Unit_INR IS NULL) AS Cost_per_Unit_INR_Null,
    SUM(Lead_Time_Days IS NULL) AS Lead_Time_Days_Null,
    SUM(Defect_Rate_Percent IS NULL) AS Defect_Rate_Percent_Null
FROM Supplier_Performance;

-- Finding NULL values in all columns of the Supply Chain Data table

SELECT
    SUM(`Product type` IS NULL) AS Product_type_Null,
    SUM(SKU IS NULL) AS SKU_Null,
    SUM(Price IS NULL) AS Price_Null,
    SUM(Availability IS NULL) AS Availability_Null,
    SUM(`Number of products sold` IS NULL) AS Products_sold_Null,
    SUM(`Revenue generated` IS NULL) AS Revenue_Null,
    SUM(`Customer demographics` IS NULL) AS Customer_demographics_Null,
    SUM(`Stock levels` IS NULL) AS Stock_levels_Null,
    SUM(`Lead times` IS NULL) AS Lead_times_Null,
    SUM(`Order quantities` IS NULL) AS Order_quantities_Null,
    SUM(`Shipping times` IS NULL) AS Shipping_times_Null,
    SUM(`Shipping carriers` IS NULL) AS Shipping_carriers_Null,
    SUM(`Shipping costs` IS NULL) AS Shipping_costs_Null,
    SUM(`Supplier name` IS NULL) AS Supplier_name_Null,
    SUM(Location IS NULL) AS Location_Null,
    SUM(`Lead time` IS NULL) AS Lead_time_Null,
    SUM(`Production volumes` IS NULL) AS Production_volumes_Null,
    SUM(`Manufacturing lead time` IS NULL) AS Manufacturing_lead_time_Null,
    SUM(`Manufacturing costs` IS NULL) AS Manufacturing_costs_Null,
    SUM(`Inspection results` IS NULL) AS Inspection_results_Null,
    SUM(`Defect rates` IS NULL) AS Defect_rates_Null,
    SUM(`Transportation modes` IS NULL) AS Transportation_modes_Null,
    SUM(Routes IS NULL) AS Routes_Null,
    SUM(Costs IS NULL) AS Costs_Null
FROM supply_chain_data;



-- Finding duplicate records in the Supplier Performance table

SELECT
    Supplier_Name,
    Cost_per_Unit_INR,
    Lead_Time_Days,
    Defect_Rate_Percent,
    COUNT(*) AS duplicate_count
FROM Supplier_Performance
GROUP BY
    Supplier_Name,
    Cost_per_Unit_INR,
    Lead_Time_Days,
    Defect_Rate_Percent
HAVING COUNT(*) > 1;

-- Finding complete duplicate records in the Supply Chain Data table

SELECT *, COUNT(*) AS duplicate_count
FROM supply_chain_data
GROUP BY
    `Product type`, SKU, Price, Availability,
    `Number of products sold`, `Revenue generated`,
    `Customer demographics`, `Stock levels`,
    `Lead times`, `Order quantities`, `Shipping times`,
    `Shipping carriers`, `Shipping costs`, `Supplier name`,
    Location, `Lead time`, `Production volumes`,
    `Manufacturing lead time`, `Manufacturing costs`,
    `Inspection results`, `Defect rates`,
    `Transportation modes`, Routes, Costs
HAVING COUNT(*) > 1;

-- Finding unique values in all columns of the Supplier Performance table

SELECT DISTINCT Supplier_Name FROM Supplier_Performance;
SELECT DISTINCT Cost_per_Unit_INR FROM Supplier_Performance;
SELECT DISTINCT Lead_Time_Days FROM Supplier_Performance;
SELECT DISTINCT Defect_Rate_Percent FROM Supplier_Performance;

-- Finding unique values in all columns of the Supply Chain Data table

SELECT DISTINCT `Product type` FROM supply_chain_data;
SELECT DISTINCT SKU FROM supply_chain_data;
SELECT DISTINCT Price FROM supply_chain_data;
SELECT DISTINCT Availability FROM supply_chain_data;
SELECT DISTINCT `Number of products sold` FROM supply_chain_data;
SELECT DISTINCT `Revenue generated` FROM supply_chain_data;
SELECT DISTINCT `Customer demographics` FROM supply_chain_data;
SELECT DISTINCT `Stock levels` FROM supply_chain_data;
SELECT DISTINCT `Lead times` FROM supply_chain_data;
SELECT DISTINCT `Order quantities` FROM supply_chain_data;
SELECT DISTINCT `Shipping times` FROM supply_chain_data;
SELECT DISTINCT `Shipping carriers` FROM supply_chain_data;
SELECT DISTINCT `Shipping costs` FROM supply_chain_data;
SELECT DISTINCT `Supplier name` FROM supply_chain_data;
SELECT DISTINCT Location FROM supply_chain_data;
SELECT DISTINCT `Lead time` FROM supply_chain_data;
SELECT DISTINCT `Production volumes` FROM supply_chain_data;
SELECT DISTINCT `Manufacturing lead time` FROM supply_chain_data;
SELECT DISTINCT `Manufacturing costs` FROM supply_chain_data;
SELECT DISTINCT `Inspection results` FROM supply_chain_data;
SELECT DISTINCT `Defect rates` FROM supply_chain_data;
SELECT DISTINCT `Transportation modes` FROM supply_chain_data;
SELECT DISTINCT Routes FROM supply_chain_data;
SELECT DISTINCT Costs FROM supply_chain_data;  

select * from supply_chain_data;
-- PHASE 01: PRODUCT TYPE ANALYSIS   

-- 1A. Which product type has the highest number of products sold?

SELECT
    `Product type`,
    SUM(`Number of products sold`) AS Total_Products_Sold
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Products_Sold DESC;
 
 -- 1B. Which product type generates the highest revenue?

SELECT
    `Product type`,
    SUM(`Revenue generated`) AS Total_Revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;

-- 1C. Which product type has the highest total stock levels?

SELECT
    `Product type`,
    SUM(`Stock levels`) AS Total_Stock
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Stock DESC;

-- 1D. Which product type has the highest average manufacturing cost?

SELECT
    `Product type`,
    AVG(`Manufacturing costs`) AS Average_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Manufacturing_Cost DESC; 

-- 1E. Which product type has the highest average defect rate?

SELECT
    `Product type`,
    AVG(`Defect rates`) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Defect_Rate DESC; 

-- PHASE 02: SUPPLIER ANALYSIS

-- 2A. Which supplier supplies the highest number of products?

SELECT
    `Supplier name`,
    COUNT(DISTINCT SKU) AS Total_Products_Supplied
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Total_Products_Supplied DESC; 

-- 2B. Which supplier has the shortest average lead time?

SELECT
    `Supplier name`,
    AVG(`Lead time`) AS Average_Lead_Time
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Lead_Time ASC; 

-- 2C. Which supplier has the highest average defect rate?

SELECT
    `Supplier name`,
    AVG(`Defect rates`) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Defect_Rate DESC;

-- 2D. Which supplier generates the highest revenue?

SELECT
    `Supplier name`,
    SUM(`Revenue generated`) AS Total_Revenue
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Total_Revenue DESC; 

-- 2E. Which supplier has the highest average manufacturing cost?

SELECT
    `Supplier name`,
    AVG(`Manufacturing costs`) AS Average_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Manufacturing_Cost DESC;

-- PHASE 03: SHIPPING ANALYSIS  

-- 3A. Which shipping carrier handles the highest number of products?

SELECT
    `Shipping carriers`,
    COUNT(*) AS Total_Products
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Total_Products DESC; 

-- 3B. Which shipping carrier has the shortest average shipping time?

SELECT
    `Shipping carriers`,
    AVG(`Shipping times`) AS Average_Shipping_Time
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Average_Shipping_Time ASC;

-- 3C. Which shipping carrier has the highest total shipping cost?

SELECT
    `Shipping carriers`,
    SUM(`Shipping costs`) AS Total_Shipping_Cost
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Total_Shipping_Cost DESC;

-- PHASE 4 – TRANSPORTATION ANALYSIS 

-- 4A. Which transportation mode has the lowest average shipping cost?

SELECT
    `Transportation modes`,
    AVG(`Shipping costs`) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Average_Shipping_Cost ASC; 

-- 4B. Which transportation mode delivers products in the shortest average time?

SELECT
    `Transportation modes`,
    AVG(`Shipping times`) AS Average_Shipping_Time
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Average_Shipping_Time ASC;

-- 4C. Which transportation mode is used the most?

SELECT
    `Transportation modes`,
    COUNT(*) AS Total_Orders
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Total_Orders DESC;

-- PHASE 5 – MANUFACTURING PERFORMANCE ANALYSIS

-- 5A. Which product type has the highest total production volume?

SELECT
    `Product type`,
    SUM(`Production volumes`) AS Total_Production_Volume
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Production_Volume DESC;

-- 5B. Which product type has the highest average manufacturing cost?

SELECT
    `Product type`,
    AVG(`Manufacturing costs`) AS Average_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Manufacturing_Cost DESC;

-- 5C. Which product type has the longest average manufacturing lead time?

SELECT
    `Product type`,
    AVG(`Manufacturing lead time`) AS Average_Manufacturing_Lead_Time
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Manufacturing_Lead_Time DESC;

-- 5D. Which product type has the highest total manufacturing cost?

SELECT
    `Product type`,
    SUM(`Manufacturing costs`) AS Total_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Manufacturing_Cost DESC;

-- 5D. Which product type has the highest total manufacturing cost?

SELECT
    `Product type`,
    SUM(`Manufacturing costs`) AS Total_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Manufacturing_Cost DESC; 


-- PHASE 6 – QUALITY ANALYSIS

-- 6A. Which product type has the highest average defect rate?

SELECT
    `Product type`,
    AVG(`Defect rates`) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Defect_Rate DESC; 

-- 6B. What is the distribution of inspection results (Pass, Fail, and Pending)?

SELECT
    `Inspection results`,
    COUNT(*) AS Total_Records
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Total_Records DESC;

-- PHASE 7 – INVENTORY ANALYSIS 

 -- 7A. Which product type has the highest total stock levels?

SELECT
    `Product type`,
    SUM(`Stock levels`) AS Total_Stock
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Stock DESC; 

-- 7B. Which products have high sales but low stock levels?

SELECT
    `SKU`,
    `Product type`,
    SUM(`Number of products sold`) AS Total_Products_Sold,
    AVG(`Stock levels`) AS Average_Stock_Level
FROM supply_chain_data
GROUP BY `SKU`, `Product type`
ORDER BY Total_Products_Sold DESC, Average_Stock_Level ASC; 

-- 7C. Which products have high stock levels but low sales?

SELECT 
    `SKU`,
    `Product type`,
    AVG(`Stock levels`) AS Average_Stock_Level,
    SUM(`Number of products sold`) AS Total_Products_Sold
FROM
    supply_chain_data
GROUP BY `SKU` , `Product type`
ORDER BY Average_Stock_Level DESC , Total_Products_Sold ASC; 

-- PHASE 8: DEMAND AND SUPPLY ANALYSIS

-- 8A. Which product type has the highest demand?

-- Demand is measured using Order Quantities.

SELECT
    `Product type`,
    SUM(`Order quantities`) AS Total_Demand
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Demand DESC; 

-- 8B. Which product type has the highest supply?

-- Supply is measured using Production Volumes.

SELECT
    `Product type`,
    SUM(`Production volumes`) AS Total_Supply
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Supply DESC; 

-- 8C. Which product types have higher demand than supply?

-- Comparison: Order Quantities vs Production Volumes.

SELECT
    `Product type`,
    SUM(`Order quantities`) AS Total_Demand,
    SUM(`Production volumes`) AS Total_Supply,
    SUM(`Order quantities`) - SUM(`Production volumes`) AS Demand_Supply_Gap
FROM supply_chain_data
GROUP BY `Product type`
HAVING SUM(`Order quantities`) > SUM(`Production volumes`)
ORDER BY Demand_Supply_Gap DESC; 

-- 8D. Which product types have higher supply than demand?

-- Comparison: Production Volumes vs Order Quantities.

SELECT
    `Product type`,
    SUM(`Production volumes`) AS Total_Supply,
    SUM(`Order quantities`) AS Total_Demand,
    SUM(`Production volumes`) - SUM(`Order quantities`) AS Excess_Supply
FROM supply_chain_data
GROUP BY `Product type`
HAVING SUM(`Production volumes`) > SUM(`Order quantities`)
ORDER BY Excess_Supply DESC; 


-- 9. Product Comparison Analysis Dashboard 

-- 9A. Top 10 Products Based on Products Sold

SELECT
    `SKU`,
    `Product type`,
    `Number of products sold`
FROM supply_chain_data
ORDER BY `Number of products sold` DESC
LIMIT 10;

-- 9B. Top 10 Products Based on Revenue

SELECT
    `SKU`,
    `Product type`,
    `Revenue generated`
FROM supply_chain_data
ORDER BY `Revenue generated` DESC
LIMIT 10;

-- 9C. Product Sales vs Stock Level Analysis

SELECT
    `SKU`,
    `Product type`,
    `Number of products sold`,
    `Stock levels`
FROM supply_chain_data
ORDER BY `Number of products sold` DESC;

-- 9D. Highest Revenue by Product Type

SELECT
    `Product type`,
    SUM(`Revenue generated`) AS Total_Revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;

--  10. Supplier Performance Analysis (Supplier_Performance Table)

-- 10A. Lowest Cost per Unit by Supplier

SELECT
    Supplier_Name,
    Cost_per_Unit_INR
FROM Supplier_Performance
ORDER BY Cost_per_Unit_INR ASC;

-- 10B. Shortest Lead Time by Supplier

SELECT
    Supplier_Name,
    Lead_Time_Days
FROM Supplier_Performance
ORDER BY Lead_Time_Days ASC;

-- 10C. Lowest Defect Rate by Supplier

SELECT
    Supplier_Name,
    Defect_Rate_Percent
FROM Supplier_Performance
ORDER BY Defect_Rate_Percent ASC;  

