-- Business Request – Monthly City-Level Trips Target Performance Report.
WITH 
Actual AS (
SELECT 
ft.city_id,
dc.city_name,
dd.month_name,
count(trip_id) As Actual_trips
from trips_db.dbo.fact_trips as FT
INNER JOIN trips_db.dbo.dim_city as DC
on dc.city_id = ft.city_id
INNER JOIN trips_db.dbo.dim_date DD
on dd.date = ft.date
group by ft.city_id,dc.city_name, month_name
),
Target As (
SELECT city_id,month_name, total_target_trips from 
targets_db.dbo.monthly_target_trips as mtt
INNER JOIN trips_db.dbo.dim_date as dd
on mtt.month = dd.date
)

SELECT 
A.city_name,
A.month_name,
A.Actual_trips,
T.total_target_trips,
CASE	
	WHEN Actual_trips - total_target_trips > 0 THEN 'Above Target'
	WHEN Actual_trips - total_target_trips < 0 THEN 'Below Target'
	ELSE NULL
END AS performance_status,
ROUND((Convert(float,Actual_trips) - convert(float,total_target_trips)) /convert(float,total_target_trips), 2) AS [%_difference]
FROM Actual AS a
RIGHT JOIN Target as T
ON a.city_id = t.city_id
AND a.month_name = t.month_name

