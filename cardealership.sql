-- use cardealership;

select * from dealership;

select * from vehicles;

SELECT 
    d.name AS dealership_name,
    v.VIN,
    v.make,
    v.model,
    v.year,
    v.color,
    v.price,
    v.SOLD
FROM dealership d
JOIN inventory i ON d.dealership_id = i.dealership_id
JOIN vehicles v ON i.VIN = v.VIN
WHERE d.dealership_id = 1;

select * from vehicles
where vin = "1FTFW1ET1EKF51234";

SELECT 
    v.VIN,
    v.make,
    v.model,
    v.year,
    d.dealership_id,
    d.name AS dealership_name,
    d.address,
    d.phone
FROM vehicles v
JOIN inventory i ON v.VIN = i.VIN
JOIN dealership d ON i.dealership_id = d.dealership_id
WHERE v.VIN = '1HGCM82633A004352';
SELECT DISTINCT
    d.name AS dealership_name,
    v.make,
    v.model,
    v.color
FROM dealership d
JOIN inventory i ON d.dealership_id = i.dealership_id
JOIN vehicles v ON i.VIN = v.VIN
WHERE v.make = 'Ford'
--   AND v.color = 'Red'-- 

SELECT 
    d.dealership_id,
    d.name AS dealership_name,
    s.id AS sale_id,
    s.sale_date,
    s.buyer_name,
    s.sale_price,
    s.payment_method,
    v.VIN,
    v.make,
    v.model,
    v.year,
    v.color
FROM sales_contracts s
JOIN vehicles v ON s.VIN = v.VIN
JOIN inventory i ON v.VIN = i.VIN
JOIN dealership d ON i.dealership_id = d.dealership_id
WHERE d.dealership_id = 3
  AND s.sale_date BETWEEN '2024-01-01' AND '2024-03-31';


