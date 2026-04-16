--Business Request 2

WIth 
Actual as (
SELECT 
	city_name,
	month_name,
	COUNT(trip_id) as Actual_trip
FROM
fact_trips AS ft
INNER JOIN dim_city as dc
ON ft.city_id = dc.city_id
INNER JOIN dim_date as dd
ON ft.date = dd.date
Group by dc.city_name,month_name
),

Target as (
Select 
city_name,
total_target_trips as target_trip,
DATENAME(MONTH, month) as month_name
from 
targets_db.dbo.monthly_target_trips as mtt
INNER JOIN dim_city dc
ON dc.city_id = mtt.city_id

)

SELECT 
a.city_name,
a.month_name,
Actual_trip,
target_trip,
CASE
	WHEN Actual_trip > target_trip THEN 'Above Target'
	ELSE 'Below Target'
END AS Performance_status,
ROUND((convert(float,Actual_trip) - convert(float,target_trip))/ convert(float,target_trip) *100 , 2) as Percentage_difference
FROM 
Actual as a
RIGHT JOIN Target as t
ON t.city_name = a.city_name 
AND t.month_name = a.month_name

 