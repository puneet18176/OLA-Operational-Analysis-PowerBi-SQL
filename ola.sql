CREATE DATABASE ola;
USE ola;

-- 1. Retrieve all successful bookings:
SELECT * FROM bookings
WHERE booking_status = 'Success';

-- 2. Find the average ride distance for each vehicle type:
SELECT Vehicle_Type, AVG(Ride_Distance) 
FROM bookings
GROUP BY Vehicle_Type;

-- 3. Get the total number of cancelled rides by customers:
SELECT COUNT(*) FROM bookings
WHERE booking_status = 'Canceled by customer';

-- 4. List the top 5 customers who booked the highest number of rides:
SELECT customer_id, COUNT(booking_id) as bookingid
FROM bookings
GROUP BY customer_id
ORDER BY bookingid DESC LIMIT 5;

-- 5. Get the number of rides cancelled by drivers 
-- due to personal and car-related issues:
SELECT COUNT(*) FROM bookings
WHERE canceled_rides_by_driver  = 'Personal & Car related issue';


-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
SELECT MAX(driver_ratings), MIN(driver_ratings) FROM bookings 
WHERE vehicle_type = 'Prime Sedan';

-- 7. Retrieve all rides where payment was made using UPI:
SELECT * FROM Bookings
WHERE Payment_method = 'UPI';

-- 8. Find the average customer rating per vehicle type:
SELECT vehicle_type, AVG(Customer_rating)
FROM bookings
GROUP BY vehicle_type;

-- 9. Calculate the total booking value of rides completed successfully:
SELECT SUM(booking_value)
FROM Bookings
WHERE booking_status = 'SUCCESS';

-- 10. List all incomplete rides along with the reason:
SELECT booking_id, Incomplete_rides_reason
FROM Bookings
WHERE incomplete_rides = 'Yes';

