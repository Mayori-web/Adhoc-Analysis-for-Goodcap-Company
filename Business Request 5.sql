-- Business Request 5
WITH  
monthly_revenue AS
(
SELECT 
	city_name,
	month_name,
	SUM(fare_amount) AS revenue
FROM fact_trips AS ft
JOIN dim_city AS dc
ON dc.city_id = ft.city_id
JOIN dim_date AS dd
ON dd.date = ft.date
GROUP BY city_name,month_name
),
ranked_revenue AS 
(
SELECT 
*,
RANK() OVER (PARTITION BY city_name order by revenue desc) As Revenue_rank
FROM monthly_revenue
),
Revenue_total AS 
(
SELECT 
	city_name,
	SUM(revenue) as total_revenue
FROM monthly_revenue
group by city_name
)

SELECT 
	R.city_name,
	month_name AS Highest_revenue_month,
	revenue,
	round(revenue/CONVERT(FLOAT,total_revenue) *100,2) as	Percentage_contribution 

FROM ranked_revenue AS R
JOIN Revenue_total AS RT
ON R.city_name = RT.city_name
WHERE Revenue_rank = 1
