-- Business Request 4
with city_total as
(
SELECT 
	city_id,
	SUM(repeat_passenger_count) AS Total_new_passenger
FROM dim_repeat_trip_distribution
group by city_id
),
city_rank as 
(
SELECT 
	city_id,
	Total_new_passenger,
	DENSE_RANK() over (order by Total_new_passenger DESC) as rank_desc,
	DENSE_RANK() over (order by Total_new_passenger ASC) as rank_asc
FROM city_total
),
city_categories as 
(
Select 
	city_id,
	Total_new_passenger,
	CASE 
		WHEN rank_desc <= 3 THEN 'Top 3'
		WHEN rank_asc <= 3 THEN 'Bottom 3'
	END as city_category
from city_rank
)

SELECT 
	city_name,
	Total_new_passenger,
	city_category
FROM city_categories AS cc
INNER JOIN dim_city AS dc
ON CC.city_id = DC.city_id
WHERE city_category IS NOT NULL
ORDER BY city_category DESC