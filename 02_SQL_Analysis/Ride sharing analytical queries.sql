CREATE DATABASE RideSharing_Analytics;
USE RideSharing_Analytics;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';

CREATE TABLE Rides (
    RideID VARCHAR(20),
    RideDate DATE,
    UserID VARCHAR(20),
    DriverID VARCHAR(20),
    Start_Location VARCHAR(100),
    End_Location VARCHAR(100),
    Distance_km DECIMAL(10,2),
    Duration_min DECIMAL(10,2),
    Fare DECIMAL(12,2),
    Tip DECIMAL(10,2),
    Rating DECIMAL(3,1),
    PaymentMethod VARCHAR(50),
    Status VARCHAR(50)
);
LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/RIDES_SQL.csv'
INTO TABLE Rides
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@RideID, @RideDate, @UserID, @DriverID,
 @Start_Location, @End_Location, @Distance_km,
 @Duration_min, @Fare, @Tip, @Rating,
 @PaymentMethod, @Status)
SET
RideID = @RideID,
RideDate = STR_TO_DATE(@RideDate, '%c/%e/%Y'),
UserID = @UserID,
DriverID = @DriverID,
Start_Location = @Start_Location,
End_Location = @End_Location,
Distance_km = @Distance_km,
Duration_min = @Duration_min,
Fare = @Fare,
Tip = @Tip,
Rating = @Rating,
PaymentMethod = @PaymentMethod,
Status = @Status;

SELECT COUNT(*) AS Total_Rides
FROM Rides;

CREATE TABLE Drivers (
    DriverID VARCHAR(20),
    Name VARCHAR(100),
    JoinDate DATE,
    City VARCHAR(50),
    VehicleType VARCHAR(50),
    TotalRides INT,
    AvgRating DECIMAL(3,2),
    IsActive VARCHAR(10)
);

LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/DRIVERS_SQL.csv'
INTO TABLE Drivers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@DriverID, @Name, @JoinDate, @City,
 @VehicleType, @TotalRides, @AvgRating, @IsActive)
SET
DriverID = @DriverID,
Name = @Name,
JoinDate = STR_TO_DATE(@JoinDate, '%c/%e/%Y'),
City = @City,
VehicleType = @VehicleType,
TotalRides = @TotalRides,
AvgRating = @AvgRating,
IsActive = @IsActive;

SELECT COUNT(*) AS Total_Drivers
FROM Drivers;

CREATE TABLE Users (
    UserID VARCHAR(20),
    Name VARCHAR(100),
    JoinDate DATE,
    City VARCHAR(50),
    ReferralUsed VARCHAR(10),
    TotalRides INT
);

LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/USERS_SQL.csv'
INTO TABLE Users
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@UserID, @Name, @JoinDate, @City, @ReferralUsed, @TotalRides)
SET
UserID = @UserID,
Name = @Name,
JoinDate = STR_TO_DATE(@JoinDate, '%c/%e/%Y'),
City = @City,
ReferralUsed = @ReferralUsed,
TotalRides = @TotalRides;

SELECT UserID, Name, JoinDate
FROM Users
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    COUNT(JoinDate) AS valid_join_dates,
    SUM(JoinDate IS NULL) AS missing_join_dates
FROM Users;

DESCRIBE Users;
TRUNCATE TABLE Users;

LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/USERS_SQL.csv'
INTO TABLE Users
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@UserID, @Name, @JoinDate, @City, @ReferralUsed, @TotalRides)
SET
UserID = @UserID,
Name = @Name,
JoinDate = STR_TO_DATE(@JoinDate, '%d/%m/%Y'),
City = @City,
ReferralUsed = @ReferralUsed,
TotalRides = @TotalRides;

SELECT
    COUNT(*) AS total_rows,
    COUNT(JoinDate) AS valid_join_dates,
    SUM(JoinDate IS NULL) AS missing_join_dates
FROM Users;

CREATE TABLE Payments (
    PaymentID VARCHAR(20),
    RideID VARCHAR(20),
    PaymentDate DATE,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(30),
    PaymentStatus VARCHAR(30),
    PromoCode VARCHAR(30)
);

LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/PAYMENTS_SQL.csv'
INTO TABLE Payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@PaymentID, @RideID, @PaymentDate, @Amount, @PaymentMethod, @PaymentStatus, @PromoCode)
SET
PaymentID = @PaymentID,
RideID = @RideID,
PaymentDate = STR_TO_DATE(@PaymentDate, '%d/%m/%Y'),
Amount = @Amount,
PaymentMethod = @PaymentMethod,
PaymentStatus = @PaymentStatus,
PromoCode = @PromoCode;

TRUNCATE TABLE Payments;

LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/PAYMENTS_SQL.csv'
INTO TABLE Payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@PaymentID, @RideID, @Amount, @PaymentDate, @PaymentMethod, @PromoApplied, @Status)
SET
PaymentID = @PaymentID,
RideID = @RideID,
Amount = @Amount,
PaymentDate = STR_TO_DATE(@PaymentDate, '%d/%m/%Y'),
PaymentMethod = @PaymentMethod,
PromoCode = @PromoApplied,
PaymentStatus = @Status;

SHOW GLOBAL VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';

LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/PAYMENTS_SQL.csv'
INTO TABLE Payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@PaymentID, @RideID, @Amount, @PaymentDate, @PaymentMethod, @PromoApplied, @Status)
SET
PaymentID = @PaymentID,
RideID = @RideID,
Amount = @Amount,
PaymentDate = STR_TO_DATE(@PaymentDate, '%m/%d/%Y'),
PaymentMethod = @PaymentMethod,
PromoCode = @PromoApplied,
PaymentStatus = @Status;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(PaymentDate) AS Valid_Dates,
    SUM(Amount) AS Total_Amount
FROM Payments;

CREATE TABLE SupportTickets (
    TicketID VARCHAR(20),
    UserID VARCHAR(20),
    RideID VARCHAR(20),
    IssueType VARCHAR(100),
    OpenDate DATE,
    CloseDate DATE,
    Status VARCHAR(30)
);

LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Downloads/pw projects/SUPPORTTICKETS_SQL.csv'
INTO TABLE SupportTickets
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@TicketID, @UserID, @RideID, @IssueType, @OpenDate, @CloseDate, @Status)
SET
TicketID = @TicketID,
UserID = @UserID,
RideID = @RideID,
IssueType = @IssueType,
OpenDate = STR_TO_DATE(NULLIF(TRIM(@OpenDate), ''), '%m/%d/%Y'),
CloseDate = STR_TO_DATE(NULLIF(TRIM(@CloseDate), ''), '%m/%d/%Y'),
Status = @Status;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(OpenDate) AS Valid_Open_Dates,
    COUNT(CloseDate) AS Valid_Close_Dates
FROM SupportTickets;

-- Next step: Verify the dates and missing values.
SELECT
    COUNT(*) AS Total_Rows,
    SUM(OpenDate IS NULL) AS Missing_Open_Dates,
    SUM(CloseDate IS NULL) AS Missing_Close_Dates,
    SUM(TicketID IS NULL) AS Missing_Ticket_IDs
FROM SupportTickets;

-- Next step: Check duplicate TicketIDs.
SELECT
    COUNT(*) AS Total_Tickets,
    COUNT(DISTINCT TicketID) AS Unique_TicketIDs
FROM SupportTickets;

-- Next step: Check the ticket status distribution.
SELECT
    Status,
    COUNT(*) AS Total_Tickets
FROM SupportTickets
GROUP BY Status
ORDER BY Total_Tickets DESC;

-- Next step: Check issue-type distribution.
SELECT
    IssueType,
    COUNT(*) AS Total_Tickets
FROM SupportTickets
GROUP BY IssueType
ORDER BY Total_Tickets DESC;

-- Next step: Check whether all support tickets are linked to valid rides.
SELECT
    COUNT(*) AS Total_Tickets,
    COUNT(r.RideID) AS Matched_Rides,
    COUNT(*) - COUNT(r.RideID) AS Unmatched_Rides
FROM SupportTickets s
LEFT JOIN Rides r
    ON s.RideID = r.RideID;

-- Next step: Check support ticket links to Users.
SELECT
    COUNT(*) AS Total_Tickets,
    COUNT(u.UserID) AS Matched_Users,
    COUNT(*) - COUNT(u.UserID) AS Unmatched_Users
FROM SupportTickets s
LEFT JOIN Users u
    ON s.UserID = u.UserID;
    
/*This result reveals an important data-quality issue: your Users table contains duplicate UserIDs, 
so the JOIN is multiplying support ticket rows.
The actual SupportTickets table still contains 240 tickets, not 419.
Let's verify the matches correctly without duplicate multiplication.
*/

SELECT
    COUNT(*) AS Total_Tickets,
    SUM(
        EXISTS (
            SELECT 1
            FROM Users u
            WHERE u.UserID = s.UserID
        )
    ) AS Matched_Users,
    SUM(
        NOT EXISTS (
            SELECT 1
            FROM Users u
            WHERE u.UserID = s.UserID
        )
    ) AS Unmatched_Users
FROM SupportTickets s;

SHOW TABLES;
DESCRIBE rides;
DESCRIBE drivers;
DESCRIBE payments;
DESCRIBE users;

SELECT
    MIN(RideDate) AS First_Ride_Date,
    MAX(RideDate) AS Last_Ride_Date,
    COUNT(*) AS Total_Rides
FROM rides;

-- Q1:Find all users who joined in 2024 and used a referral.
SELECT
    UserID,
    Name,
    JoinDate,
    City,
    ReferralUsed
FROM users
WHERE YEAR(JoinDate) = 2024
  AND UPPER(ReferralUsed) = 'YES';
  
SELECT
    COUNT(*) AS Matching_Records,
    COUNT(DISTINCT UserID) AS Unique_Users
FROM users
WHERE YEAR(JoinDate) = 2024
  AND UPPER(ReferralUsed) = 'YES';

-- Q2:Find all rides over 30 km that were paid by Wallet and completed successfully
SELECT
    RideID,
    RideDate,
    UserID,
    DriverID,
    Distance_km,
    Fare,
    PaymentMethod,
    Status
FROM rides
WHERE Distance_km > 30
  AND UPPER(PaymentMethod) = 'WALLET'
  AND UPPER(Status) = 'COMPLETED';

SELECT
    RideID,
    RideDate,
    DriverID,
    Distance_km,
    PaymentMethod,
    Status
FROM rides
WHERE Distance_km > 30
  AND PaymentMethod = 'Wallet'
  AND Status = 'Completed';

-- Q3:Get the count of rides per driver.
SELECT
    DriverID,
    COUNT(*) AS Total_Rides
FROM rides
GROUP BY DriverID
ORDER BY Total_Rides DESC;

-- Q4:Which drivers have not completed any rides in the last 60 days?
SELECT
    d.DriverID,
    d.Name,
    d.City
FROM drivers d
WHERE NOT EXISTS (
    SELECT 1
    FROM rides r
    WHERE r.DriverID = d.DriverID
      AND r.Status = 'Completed'
      AND r.RideDate >= DATE_SUB(
          (SELECT MAX(RideDate) FROM rides),
          INTERVAL 60 DAY
      )
);

-- Q5:Find all support tickets whose status is not 'Resolved'.
SELECT
    st.TicketID,
    st.UserID,
    st.RideID,
    st.IssueType,
    st.Status,
    r.RideDate,
    (
        SELECT MIN(u.Name)
        FROM users u
        WHERE u.UserID = st.UserID
    ) AS UserName
FROM supporttickets st
LEFT JOIN rides r
    ON st.RideID = r.RideID
WHERE st.Status <> 'Resolved';

-- Q6:Get the average fare per vehicle type.(We'll connect rides with drivers because VehicleType is stored in the Drivers table)
SELECT
    d.VehicleType,
    ROUND(AVG(r.Fare), 2) AS Average_Fare
FROM rides r
JOIN drivers d
    ON r.DriverID = d.DriverID
GROUP BY d.VehicleType
ORDER BY Average_Fare DESC;

-- Q7:How many completed rides were made using each payment method in each city?
SELECT
    d.City,
    r.PaymentMethod,
    COUNT(*) AS Completed_Rides
FROM rides r
JOIN drivers d
    ON r.DriverID = d.DriverID
WHERE r.Status = 'Completed'
GROUP BY
    d.City,
    r.PaymentMethod
ORDER BY
    d.City,
    Completed_Rides DESC;

-- Q8:Get average distance and duration per driver.
SELECT
    DriverID,
    ROUND(AVG(Distance_km), 2) AS Average_Distance,
    ROUND(AVG(Duration_min), 2) AS Average_Duration
FROM rides
GROUP BY DriverID
ORDER BY Average_Distance DESC;

-- Q9:Which drivers have the highest average tip-to-fare ratio?
SELECT
    DriverID,
    ROUND(AVG((Tip / Fare) * 100), 2) AS Avg_Tip_Fare_Ratio
FROM rides
WHERE Fare > 0
GROUP BY DriverID
ORDER BY Avg_Tip_Fare_Ratio DESC
LIMIT 10;

-- Q10:Show total number of support tickets per issue type per city.
SELECT
    d.City,
    st.IssueType,
    COUNT(*) AS Total_Tickets
FROM supporttickets st
JOIN rides r
    ON st.RideID = r.RideID
JOIN drivers d
    ON r.DriverID = d.DriverID
GROUP BY
    d.City,
    st.IssueType
ORDER BY
    d.City,
    Total_Tickets DESC;

-- Q11:Rank drivers within each city by total completed rides.
SELECT
    DriverID,
    City,
    Total_Completed_Rides,
    RANK() OVER (
        PARTITION BY City
        ORDER BY Total_Completed_Rides DESC
    ) AS Driver_Rank
FROM (
    SELECT
        d.DriverID,
        d.City,
        COUNT(r.RideID) AS Total_Completed_Rides
    FROM drivers d
    LEFT JOIN rides r
        ON d.DriverID = r.DriverID
       AND r.Status = 'Completed'
    GROUP BY
        d.DriverID,
        d.City
) AS Driver_Rides
ORDER BY
    City,
    Driver_Rank;

-- Q12:Calculate cumulative revenue per user ordered by RideDate.
SELECT
    UserID,
    RideID,
    RideDate,
    Fare,
    Tip,
    ROUND(Fare + Tip, 2) AS Ride_Revenue,
    ROUND(
        SUM(Fare + Tip) OVER (
            PARTITION BY UserID
            ORDER BY RideDate, RideID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Cumulative_Revenue
FROM rides
ORDER BY UserID, RideDate, RideID;

-- Q13:Find the last ride date for each user.
SELECT
    UserID,
    MAX(RideDate) AS Last_Ride_Date
FROM rides
GROUP BY UserID
ORDER BY Last_Ride_Date DESC;

-- Q14:For each ride, show the average fare given by that user up to that point.
SELECT
    UserID,
    RideID,
    RideDate,
    Fare,
    ROUND(
        AVG(Fare) OVER (
            PARTITION BY UserID
            ORDER BY RideDate, RideID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Running_Average_Fare
FROM rides
ORDER BY UserID, RideDate, RideID;

-- Q15:Find users who have submitted support tickets but never tipped on any ride.
SELECT DISTINCT
    st.UserID
FROM supporttickets st
WHERE EXISTS (
    SELECT 1
    FROM rides r
    WHERE r.UserID = st.UserID
)
AND NOT EXISTS (
    SELECT 1
    FROM rides r
    WHERE r.UserID = st.UserID
      AND r.Tip > 0
)
ORDER BY st.UserID;

-- Q16:Find drivers whose monthly average rating is increasing for the past 3 months.
WITH Monthly_Ratings AS (
    SELECT
        DriverID,
        DATE_FORMAT(RideDate, '%Y-%m') AS Ride_Month,
        AVG(Rating) AS Avg_Monthly_Rating
    FROM rides
    WHERE Status = 'Completed'
    GROUP BY
        DriverID,
        DATE_FORMAT(RideDate, '%Y-%m')
),
Rating_Changes AS (
    SELECT
        DriverID,
        Ride_Month,
        Avg_Monthly_Rating,
        LAG(Avg_Monthly_Rating, 1) OVER (
            PARTITION BY DriverID
            ORDER BY Ride_Month
        ) AS Previous_Month_Rating,
        LAG(Avg_Monthly_Rating, 2) OVER (
            PARTITION BY DriverID
            ORDER BY Ride_Month
        ) AS Two_Months_Ago_Rating
    FROM Monthly_Ratings
)
SELECT
    DriverID,
    Ride_Month,
    ROUND(Two_Months_Ago_Rating, 2) AS Two_Months_Ago,
    ROUND(Previous_Month_Rating, 2) AS Previous_Month,
    ROUND(Avg_Monthly_Rating, 2) AS Current_Month
FROM Rating_Changes
WHERE Two_Months_Ago_Rating IS NOT NULL
  AND Previous_Month_Rating > Two_Months_Ago_Rating
  AND Avg_Monthly_Rating > Previous_Month_Rating
ORDER BY DriverID;

-- Q17:Find the top 3 cities by total revenue using a subquery.
SELECT
    City,
    ROUND(Total_Revenue, 2) AS Total_Revenue
FROM (
    SELECT
        d.City,
        SUM(r.Fare + r.Tip) AS Total_Revenue
    FROM rides r
    JOIN drivers d
        ON r.DriverID = d.DriverID
    GROUP BY d.City
) AS City_Revenue
ORDER BY Total_Revenue DESC
LIMIT 3;

-- Q18:Rides completed by drivers in their home city
SELECT DISTINCT Start_Location, End_Location
FROM rides
LIMIT 20;

-- Q19:Completed rides in the driver's home city
SELECT
    d.DriverID,
    d.Name,
    d.City AS Home_City,
    COUNT(r.RideID) AS Completed_Rides_In_Home_City
FROM drivers d
LEFT JOIN rides r
    ON d.DriverID = r.DriverID
    AND r.Status = 'Completed'
    AND (
        r.Start_Location = d.City
        OR r.End_Location = d.City
    )
GROUP BY d.DriverID, d.Name, d.City
ORDER BY Completed_Rides_In_Home_City DESC;

-- Q20:Most commonly used vehicle type among drivers with more than 1,000 rides.
SELECT
    MIN(TotalRides) AS Minimum_Rides,
    MAX(TotalRides) AS Maximum_Rides,
    COUNT(*) AS Total_Drivers_Above_1000
FROM drivers
WHERE TotalRides > 1000;

-- Q19 — Most commonly used vehicle type
SELECT
    VehicleType,
    COUNT(*) AS Total_Drivers
FROM drivers
WHERE TotalRides > 1000
GROUP BY VehicleType
ORDER BY Total_Drivers DESC;

-- Q20:Users with more than 5 rides but no successful payments
SELECT
    PaymentStatus,
    COUNT(*) AS Total_Payments
FROM payments
GROUP BY PaymentStatus
ORDER BY Total_Payments DESC;

SELECT
    r.UserID,
    COUNT(DISTINCT r.RideID) AS Total_Rides
FROM rides r
GROUP BY r.UserID
HAVING COUNT(DISTINCT r.RideID) > 5
AND NOT EXISTS (
    SELECT 1
    FROM rides r2
    JOIN payments p
        ON r2.RideID = p.RideID
    WHERE r2.UserID = r.UserID
      AND p.PaymentStatus = 'Success'
)
ORDER BY Total_Rides DESC;

-- Q21 — Drivers with the highest average fare per minute
SELECT
    DriverID,
    ROUND(AVG(Fare / Duration_min), 2) AS Avg_Fare_Per_Minute
FROM rides
WHERE Distance_km > 10
  AND Duration_min > 0
GROUP BY DriverID
ORDER BY Avg_Fare_Per_Minute DESC
LIMIT 10;
