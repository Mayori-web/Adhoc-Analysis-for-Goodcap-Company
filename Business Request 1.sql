-- Business Request 1


SELECT 
	city_name,
	COUNT(trip_id) as total_trip,
	AVG(fare_amount) as	Avg_fare_per_trip,
	SUM(fare_amount) / SUM(distance_travelled_km) AS Avg_fare_per_km,
	ROUND(CONVERT(FLOAT,COUNT(trip_id)) / (SELECT COUNT(trip_id) FROM fact_trips) *100,2)  AS	percentage_contribution_to_total_trips
FROM
fact_trips AS ft
INNER JOIN dim_city as dc
ON ft.city_id = dc.city_id
Group by dc.city_name

