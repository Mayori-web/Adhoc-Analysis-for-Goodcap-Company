WITH monthly_city_rate AS (
SELECT 
	city_name,
	month_name as month,
	SUM(total_passengers) as total_passengers,
	SUM(repeat_passengers) as repeat_passengers
FROM fact_passenger_summary AS fp
INNER JOIN dim_city AS dc
ON dc.city_id = fp.city_id
INNER JOIN dim_date AS dd
ON dd.start_of_month = fp.month
group by city_name, month_name
),
city_repeat_passenger AS
(
SELECT
	CITY_NAME,
	SUM(total_passengers) as total_passengers_city,
	SUM(repeat_passengers) as repeat_passengers_city
FROM monthly_city_rate
GROUP BY city_name
)

SELECT 
	MCR.city_name,
	month,
	total_passengers,
	repeat_passengers,
	ROUND(repeat_passengers/CONVERT(FLOAT,total_passengers) * 100,2) AS Monthly_repeat_passenger_rate,
	ROUND(repeat_passengers_city/CONVERT(FLOAT,total_passengers_city) * 100,2) AS City_repeat_passenger_rate 
FROM monthly_city_rate AS MCR
INNER JOIN city_repeat_passenger AS CRP
ON CRP.city_name = MCR.city_name
ORDER BY city_name, month

