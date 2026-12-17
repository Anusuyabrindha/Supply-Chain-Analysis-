use project_supply_chain_data;
show tables ;
describe Supplier_Performance;
describe supply_chain_data;
shipppselect * from Supplier_Performance;
select count(*) as no_of_row from supply_chain_data;
select count(*) as total_columns
from information_schema.columns
WHERE table_schema = 'project_supply_chain_data'  and table_name ='supply_chain_data';
select price is null from  supply_chain_data;
select 'product type' is null from supply_chain_data;
select sku is not null from supply_chain_data;
SELECT
    SUM(`product type` IS NULL) AS product_type_null,
    SUM(SKU IS NULL) AS sku_null,
    SUM(Price IS NULL) AS price_null,
    SUM(Availability IS NULL) AS availability_null,
    SUM(`Number of Products Sold` IS NULL) AS products_sold_null,
    SUM(`Revenue Generated` IS NULL) AS revenue_null,
    SUM(`Customer Demographics` IS NULL) AS demographics_null,
    SUM(`Stock Levels` IS NULL) AS stock_null,
    SUM(`Lead Times` IS NULL) AS lead_times_null,
    SUM(`Order Quantities` IS NULL) AS order_quantities_null,
    SUM(`Shipping Times` IS NULL) AS shipping_times_null,
    SUM(`Shipping Carriers` IS NULL) AS shipping_carriers_null,
    SUM(`Shipping Costs` IS NULL) AS shipping_costs_null,
    SUM(`Supplier Name` IS NULL) AS supplier_name_null,
    SUM(Location IS NULL) AS location_null,
    SUM(`Lead Time` IS NULL) AS lead_time_null,
    SUM(`Production Volumes` IS NULL) AS production_volumes_null,
    SUM(`Manufacturing Lead Time` IS NULL) AS manufacturing_lead_time_null,
    SUM(`Manufacturing Costs` IS NULL) AS manufacturing_costs_null,
    SUM(`Inspection Results` IS NULL) AS inspection_results_null,
    SUM(`Defect Rates` IS NULL) AS defect_rates_null,
    SUM(`Transportation Modes` IS NULL) AS transportation_modes_null,
    SUM(Routes IS NULL) AS routes_null,
    SUM(Costs IS NULL) AS costs_null
FROM supply_chain_data;

select count(*)  as balnk_check from supply_chain_data where trim('product type') ='';
select count(*)  as balnk_check from supply_chain_data where trim(sku) ='';
select count(*)  as balnk_check from supply_chain_data where trim(price) ='';
select count(*)  as balnk_check from supply_chain_data where trim(availability) ='';
select count(*)  as balnk_check from supply_chain_data where trim('Number of Products Sold') ='';
select count(*)  as balnk_check from supply_chain_data where trim('Revenue generated') ='';
select count(*)  as balnk_check from supply_chain_data where trim('Customer Demographics') ='';


SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT_WS('|',
        `product type`, SKU, Price, Availability,
        `Number of Products Sold`, `Revenue Generated`,
        `Customer Demographics`, `Stock Levels`,
        `Lead Times`, `Order Quantities`, `Shipping Times`,
        `Shipping Carriers`, `Shipping Costs`, `Supplier Name`,
        Location, `Lead Time`, `Production Volumes`,
        `Manufacturing Lead Time`, `Manufacturing Costs`,
        `Inspection Results`, `Defect Rates`,
        `Transportation Modes`, Routes, Costs
    )) AS unique_rows
FROM supply_chain_data;

select count(distinct sku) from supply_chain_data;

select `product type` , count(*) as category from supply_chain_data
group by `product type`;
select `product type` , sum(`Number of Products Sold`) as product from supply_chain_data
group by `product type` order by product desc;
select  sku, availability  from  supply_chain_data order by Availability desc limit 5;
select sku, availability , `Revenue Generated`  from  supply_chain_data order by Availability and `Revenue Generated` desc limit 5;
select `Customer demographics`, count(*) as customer from supply_chain_data
group by  `Customer demographics`;

SELECT
    `Inspection Results`,
    COUNT(*) AS inspection_count
FROM supply_chain_data
GROUP BY `Inspection Results`;


SELECT
    `Shipping Carriers`,
    COUNT(*) AS carrier_count
FROM supply_chain_data
GROUP BY `Shipping Carriers`;

select `transportation modes`, count(*) as transport from supply_chain_data
group by  `transportation modes`;

select routes, count(*)as route from supply_chain_data
group by routes;

SELECT
    SUM(`price` < 0) AS negative_price,
    SUM(availability < 0) AS negative_availability,
    SUM(`number of products sold` < 0) AS negative_products_sold,
    SUM(`revenue generated` < 0) AS negative_revenue,
    SUM(`stock levels` < 0) AS negative_stock,
    SUM(`lead times` < 0) AS negative_lead_times,
    SUM(`order quantities` < 0) AS negative_order_quantities,
    SUM(`shipping times` < 0) AS negative_shipping_times,
    SUM(`shipping costs` < 0) AS negative_shipping_costs,
    SUM(`lead time` < 0) AS negative_lead_time,
    SUM(`production volumes` < 0) AS negative_production_volumes,
    SUM(`manufacturing lead time` < 0) AS negative_manufacturing_lead_time,
    SUM(`manufacturing costs` < 0) AS negative_manufacturing_costs,
    SUM(`defect rates` < 0) AS negative_defect_rates,
    SUM(`costs` < 0) AS negative_costs
FROM supply_chain_data;


SELECT
    SUM(price = 0) AS zero_price,
    SUM(availability = 0) AS zero_availability,
    SUM(`number of products sold` = 0) AS zero_products_sold,
    SUM(`revenue generated` = 0) AS zero_revenue,
    SUM(`stock levels` = 0) AS zero_stock,
    SUM(`lead times` = 0) AS zero_lead_times,
    SUM(`order quantities` = 0) AS zero_order_quantities,
    SUM(`shipping times` = 0) AS zero_shipping_times,
    SUM(`shipping costs` = 0) AS zero_shipping_costs,
    SUM(`lead time` = 0) AS zero_lead_time,
    SUM(`production volumes` = 0) AS zero_production_volumes,
    SUM(`manufacturing lead time` = 0) AS zero_manufacturing_lead_time,
    SUM(`manufacturing costs` = 0) AS zero_manufacturing_costs,
    SUM(`defect rates` = 0) AS zero_defect_rates,
    SUM(`costs` = 0) AS zero_costs
FROM supply_chain_data;



-- product performance analysis:
select * from supply_chain_data;
select `product type` , count(*) as total_product_type from supply_chain_data
group by `product type` order by total_product_type desc;

select `product type` , sum(`Number of products sold`) as total_quantity from supply_chain_data
group by `product type` order by total_quantity  desc ;


select sku,  `Number of products sold` from  supply_chain_data
order by `Number of products sold` desc limit 5 ;

select `product type`, avg(price) as total_price  from supply_chain_data
group by `product type` order by total_price desc;

select `product type`, sum(`Revenue generated`) as total_income from supply_chain_data
group by `product type` order by total_income desc;

select sku,  `Revenue generated` from  supply_chain_data
order by `Revenue generated` desc limit 5 ;

select  `customer demographics`, count(`customer demographics` ) as total_customer_type  from supply_chain_data
group by  `customer demographics` order by count(`customer demographics` )desc;

select `product type` , sum(availability) as total_available_product from supply_chain_data
group by `Product type` order by  total_available_product desc;

select `product type` , sum(`stock levels`) as total_stock from supply_chain_data
group by `product type`  order by total_stock desc ;


select `product type`, sum(`order quantities`) as total_order from supply_chain_data
group by `Product type`  order by total_order desc;

select `product type`, sum(`Number of products sold`) / sum(`stock levels`) as ratio 
from supply_chain_data group by `Product type` ;


-- supplier performance analysis :
select * from Supplier_Performance;
select * from supply_chain_data;
select `supplier name`, count(`supplier name`) as supplier_type from supply_chain_data
group by `Supplier name`;

select location , count(location)as total_location from supply_chain_data
group by location;

select `supplier name`, sum(`production volumes`) as total_product from supply_chain_data
group by `Supplier name` order by total_product desc;

select `supplier name` , avg(`lead time`) from supply_chain_data
group by `Supplier name` order by  avg(`lead time`) desc;

select `supplier name`, avg(`manufacturing costs`) as avg_cost from supply_chain_data
group by `supplier name` order by avg_cost desc;


select `supplier name`, avg(`Defect rates`) as avg_defect from supply_chain_data
group by `supplier name` order by avg_defect desc ;



SELECT 
    s.*,
    sp.Cost_per_Unit_INR AS Benchmark_Cost_Per_Unit,
    sp.Lead_Time_Days AS Benchmark_Lead_Time,
    sp.Defect_Rate_Percent AS Benchmark_Defect_Rate
FROM supply_chain_data s
LEFT JOIN Supplier_Performance sp
    ON CASE 
        WHEN s.`Supplier name` IN ('Supplier 1', 'Supplier 2') THEN 'Supplier A'
        WHEN s.`Supplier name` IN ('Supplier 3', 'Supplier 4') THEN 'Supplier B'
        ELSE 'Supplier C'
    END = sp.`Supplier_Name`;
    
    
    
CREATE OR REPLACE VIEW v_supply_chain_merged AS
SELECT 
    s.*,
    sp.Cost_per_Unit_INR AS Benchmark_Cost_Per_Unit,
    sp.Lead_Time_Days AS Benchmark_Lead_Time,
    sp.Defect_Rate_Percent AS Benchmark_Defect_Rate
FROM supply_chain_data s
LEFT JOIN supplier sp
    ON CASE 
        WHEN s.`Supplier name` IN ('Supplier 1', 'Supplier 2') THEN 'Supplier A'
        WHEN s.`Supplier name` IN ('Supplier 3', 'Supplier 4') THEN 'Supplier B'
        ELSE 'Supplier C'
    END = sp.`Supplier_Name`;

select `product type` , sum(`stock levels`) as total_stock from supply_chain_data
group by `product type`  order by total_stock desc;

select `product type`,  sum(`stock levels`) as total_stock, sum(`number of products sold`)as total_quanty
from supply_chain_data  group by `product type` order by  total_quanty, total_stock desc; 

select `product type`, sum(`production volumes`) as total_volume , sum(`number of products sold`) as total_sold 
from supply_chain_data group by `Product type` ;

select `product type`, avg(`Manufacturing lead time`) as average from supply_chain_data
group by `Product type` order by average desc;


select `product type`,  avg(`manufacturing costs`) as  total_cost from supply_chain_data
group by `product type` order by total_cost desc;

select `supplier name`,`inspection results`, count(`inspection results`) as total from supply_chain_data
group by  `supplier name` ,`inspection results` order by total desc;  

select `supplier name` , count(`inspection results`)as total  from supply_chain_data
group by `Supplier name`;

select `supplier name`, count(`inspection results`) as total from supply_chain_data where `inspection results`='Fail'
group by  `supplier name` ;

select `supplier name`, avg(`defect rates`) as average from supply_chain_data
group by `supplier name` order by average desc ;

select * from supply_chain_data;
select `shipping carriers`, avg(`shipping times`) as average from supply_chain_data
group by `Shipping carriers` order by average desc ;

select `shipping carriers`, avg(`shipping costs`) as average from supply_chain_data
group by `shipping carriers` order by average  desc;

select `transportation modes`, avg(`shipping times`) as average from supply_chain_data
group by `transportation modes` order by average desc;

select  `transportation modes`, avg(`shipping costs`) as average from supply_chain_data
group by `transportation modes` order by average desc;

select  Routes , avg(`shipping times`)as average from supply_chain_data
group by Routes  order by average desc;

select  Routes , avg(`shipping costs`)as average from supply_chain_data
group by Routes  order by average desc;

select `shipping carriers`, `transportation modes`,count(*) as total, avg(`shipping times`)as average 
from supply_chain_data group by  `shipping carriers`, `transportation modes` order by average desc;

select `shipping carriers`, `transportation modes`,count(*) as total, avg(`shipping costs`)as average 
from supply_chain_data group by  `shipping carriers`, `transportation modes` order by average desc;

select `product type`, sum(`production volumes`)/sum(`number of products sold`) as ratio from 
supply_chain_data group by `Product type`;

select sum(`production volumes`)-sum(`number of products sold`) as total from supply_chain_data;

select sum(`Revenue generated`) as total from supply_chain_data ;
select sum(`number of products sold`) as total from supply_chain_data;
select sum(`Production Volumes`)as total from supply_chain_data;


