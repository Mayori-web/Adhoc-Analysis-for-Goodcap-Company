--- Business Request -3: City-Level Repeat passenger Trip Frequency Report

SELECT
	DC.city_name,
	ROUND(SUM(CASE WHEN trip_count = '2-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2)  as '2-Trips',
	ROUND(SUM(CASE WHEN trip_count = '3-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '3-Trips',
	ROUND(SUM(CASE WHEN trip_count = '4-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '4-Trips',
	ROUND(SUM(CASE WHEN trip_count = '5-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '5-Trips',
	ROUND(SUM(CASE WHEN trip_count = '6-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '6-Trips',
	ROUND(SUM(CASE WHEN trip_count = '7-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '7-Trips',
	ROUND(SUM(CASE WHEN trip_count = '8-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '8-Trips',
	ROUND(SUM(CASE WHEN trip_count = '9-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '9-Trips',
	ROUND(SUM(CASE WHEN trip_count = '10-trips' THEN repeat_passenger_count ELSE 0 END)
	/ CONVERT(FLOAT,SUM(repeat_passenger_count)) *100,2) as '10-Trips'

FROM dim_repeat_trip_distribution AS r
INNER JOIN dim_city AS dc
ON R.city_id = DC.city_id
GROUP BY DC.city_name
ORDER BY dc.city_name

