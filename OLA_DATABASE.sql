create database OLA;
USE OLA;
-- #1Retrieve all successful bookings
create view Successful_Bookings as

select * FROM BOOKINGS
where Booking_Status = "Success";

- #1Retrieve all successful bookings
select * from successful_bookings;

-- 2 Find the average ride distance for each vehicle type
 create view ride_distance_for_each_vehicle as
 
SELECT  Vehicle_Type ,AVG(Ride_Distance) 
 as avg_distance FROM bookings
GROUP BY  Vehicle_Type;

select * from ride_distance_for_each_vehicle;

-- 3) Get the total number of canceled rides by customers


 create view canceled_rides_customers as
SELECT COUNT(*)
FROM bookings
WHERE booking_status = 'Canceled by Customer';

select * from canceled_rides_customers;

-- 4) List the top 5 customers who booked the highest number of rides
create view top_5_customers as

select Customer_ID ,count(Booking_ID) as total_ride
from bookings
group by Customer_ID
order by Customer_ID  desc limit 5;

select* from top_5_customers;

-- 5) Get the number of rides canceled by drivers due to personal and other reasons
create view rides_canceled_by_drivers as

SELECT COUNT(*)
FROM bookings
WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';

select * from rides_canceled_by_drivers;

-- 6)Find the maximum and minimum driver ratings for Prime Sedan bookings

select max(Driver_Ratings) ,min(Driver_Ratings)
from bookings
where Vehicle_Type= "Prime Sedan";

-- 7)Retrieve all rides where payment was made using UPI
select *
from bookings
where Payment_Method = "UPI";

-- 8)Find the average customer rating per vehicle type
Select   Vehicle_Type,AVG(Customer_Rating)
from bookings
group by  Vehicle_Type;


-- 9)Calculate the total booking value of rides completed successfully

select  sum(Booking_Value)
from bookings
where Booking_Status = "Success";

-- 10) List all incomplete rides along with the reason
select Booking_ID,Incomplete_Rides_Reason
from bookings
where  Incomplete_Rides= "yes";

SELECT user, host, plugin 
FROM mysql.user
WHERE user = 'saadm';

SHOW DATABASES;


