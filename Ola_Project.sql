Create Database Ola;
Use Ola;
SELECT COUNT(*) FROM bookings;

#SUCCESS BOOKINGS
SELECT COUNT (*) AS Success_bookings FROM bookings WHERE Booking_Status='Success';

#AVG DISTANCE OF EACH VEH
SELECT Vehicle_Type,AVG(Ride_Distance)AS Avg_Distance From bookings GROUP BY Vehicle_Type;

#CANCELLED BY CUSTOMERS
SELECT COUNT(*)AS Cancelled_By_Custometr FROM bookings WHERE booking_status='Canceled by Customer';

#Top 5 Customers
SELECT TOP 5 Customer_ID, COUNT(*)AS Total_Rides FROM bookings GROUP BY Customer_ID ORDER BY Total_Rides DESC;

#CANCELLED FROM PERSONAL ISSUE
SELECT COUNT(*)AS Driver_Cancelled FROM bookings WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';

#MAX AND MIN REATING FOR PRIME SEDAN
SELECT MAX(Driver_Ratings) AS Max_Rating,MIN(Driver_Ratings) AS Min_Rating FROM BOOKINGS WHERE Vehicle_Type='Prime Sedan';

#RIDES PAYED USING UPI
SELECT*FROM bookings WHERE Payment_Method = 'UPI';

#AVG CUSTOMER RATING FOR EACH VEHICLE
SELECT Vehicle_Type,AVG(Customer_Rating) AS Avg_Rating FROM bookings GROUP BY Vehicle_Type;

#SUCCESS RIDES TOTAL BOOKING VALUE
SELECT SUM(Booking_Value) AS Total_Value FROM bookings WHERE Booking_Status ='SuccesS';

#INCOMPLETE RIDES AND REASON
SELECT Booking_ID,Incomplete_Rides_Reason FROM bookings WHERE Incomplete_Rides =1;