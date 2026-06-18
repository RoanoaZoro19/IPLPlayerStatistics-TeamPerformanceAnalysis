create database project;
use project ;
CREATE TABLE IPL_2025_Stats (
    Player_ID INT PRIMARY KEY,
    Player_Name VARCHAR(40),
    Team VARCHAR(20),
    Matches_Played INT,
    Runs_Scored INT,
    Wickets_Taken INT,
    Batting_Average DECIMAL(5,2),
    Strike_Rate DECIMAL(6,2),
    Salary DECIMAL(10,2),
    Category VARCHAR(20)
);

INSERT INTO IPL_2025_Stats VALUES
(1,'Sai Sudharsan','GT',15,759,0,54.21,156.17,18000000,'Batsman'),
(2,'Suryakumar Yadav','MI',16,717,0,65.18,167.91,17000000,'Batsman'),
(3,'Virat Kohli','RCB',15,657,0,54.75,144.71,21000000,'Batsman'),
(4,'Shubman Gill','GT',15,650,0,50.00,155.87,19000000,'Batsman'),
(5,'Mitchell Marsh','LSG',13,627,0,48.23,163.18,16000000,'All-Rounder'),
(6,'Shreyas Iyer','PBKS',17,604,0,50.33,146.00,15000000,'Batsman'),
(7,'KL Rahul','DC',14,539,0,49.00,145.20,17000000,'Batsman'),
(8,'Yashasvi Jaiswal','RR',14,559,0,43.00,158.00,14000000,'Batsman'),
(9,'Nicholas Pooran','LSG',14,524,0,42.10,178.00,16000000,'Wicket Keeper'),
(10,'Jos Buttler','GT',14,538,0,59.78,160.50,18000000,'Wicket Keeper'),

(11,'Prasidh Krishna','GT',15,25,25,0.00,0.00,12000000,'Bowler'),
(12,'Noor Ahmad','CSK',14,30,24,0.00,0.00,11000000,'Bowler'),
(13,'Josh Hazlewood','RCB',12,15,22,0.00,0.00,13000000,'Bowler'),
(14,'Trent Boult','MI',16,20,22,0.00,0.00,12500000,'Bowler'),
(15,'Arshdeep Singh','PBKS',17,18,21,0.00,0.00,11500000,'Bowler'),
(16,'Sai Kishore','GT',15,22,19,0.00,0.00,10000000,'Bowler'),
(17,'Jasprit Bumrah','MI',12,10,18,0.00,0.00,18000000,'Bowler'),
(18,'Varun Chakravarthy','KKR',13,15,17,0.00,0.00,11000000,'Bowler'),
(19,'Mohammed Siraj','GT',15,12,16,0.00,0.00,12000000,'Bowler'),
(20,'Kuldeep Yadav','DC',14,18,15,0.00,0.00,11000000,'Bowler'),

(21,'Riyan Parag','RR',14,393,2,35.00,151.00,9000000,'All-Rounder'),
(22,'Hardik Pandya','MI',14,312,14,31.20,150.00,18000000,'All-Rounder'),
(23,'Ravindra Jadeja','CSK',14,301,13,32.10,145.00,17000000,'All-Rounder'),
(24,'Axar Patel','DC',14,280,11,30.00,142.00,15000000,'All-Rounder'),
(25,'Sunil Narine','KKR',14,290,12,28.00,165.00,16000000,'All-Rounder');

-- 1 top 5 run scorers
SELECT Player_Name,Runs_Scored
FROM IPL_2025_Stats
ORDER BY Runs_Scored DESC
LIMIT 5;

-- 2 Top 5 Wicket Takers
SELECT Player_Name,Wickets_Taken
FROM IPL_2025_Stats
ORDER BY Wickets_Taken DESC
LIMIT 5;

-- 3 Team-wise Total Runs
SELECT Team,
SUM(Runs_Scored)
FROM IPL_2025_Stats
GROUP BY Team;

-- 4 Team-wise Wickets
SELECT Team,
SUM(Wickets_Taken)
FROM IPL_2025_Stats
GROUP BY Team;

-- 5 Players Above Average Salary
SELECT *
FROM IPL_2025_Stats
WHERE Salary >
(
SELECT AVG(Salary)
FROM IPL_2025_Stats
);

-- 6 Highest Paid Player
SELECT *
FROM IPL_2025_Stats
ORDER BY Salary DESC
LIMIT 1;

-- 7 Orange Cap Analysis
SELECT Player_Name,Runs_Scored
FROM IPL_2025_Stats
ORDER BY Runs_Scored DESC
LIMIT 1;

-- 8 Purple Cap Analysis
SELECT Player_Name,Wickets_Taken
FROM IPL_2025_Stats
ORDER BY Wickets_Taken DESC
LIMIT 1;

-- 9 Team With Highest Runs
SELECT Team,
SUM(Runs_Scored) AS Total_Runs
FROM IPL_2025_Stats
GROUP BY Team
ORDER BY Total_Runs DESC;

-- 10 Team With Highest Wickets
SELECT Team,
SUM(Wickets_Taken) AS Total_Wickets
FROM IPL_2025_Stats
GROUP BY Team
ORDER BY Total_Wickets DESC;

-- 11 Query 10 – Lowest Paid Player
SELECT *
FROM IPL_2025_Stats
ORDER BY Salary ASC
LIMIT 1;

-- 11 Players Above Average Salary
SELECT *
FROM IPL_2025_Stats
WHERE Salary >
(
SELECT AVG(Salary)
FROM IPL_2025_Stats
);


-- 12  Orange Cap Holder
SELECT Player_Name,Runs_Scored
FROM IPL_2025_Stats
ORDER BY Runs_Scored DESC
LIMIT 1;

-- 13  Purple Cap Holder
SELECT Player_Name,Wickets_Taken
FROM IPL_2025_Stats
ORDER BY Wickets_Taken DESC
LIMIT 1;

-- 14  Team With Highest Runs
SELECT Team,
SUM(Runs_Scored) AS Total_Runs
FROM IPL_2025_Stats
GROUP BY Team
ORDER BY Total_Runs DESC;
-- 15  Team With Highest Wickets
SELECT Team,
SUM(Wickets_Taken) AS Total_Wickets
FROM IPL_2025_Stats
GROUP BY Team
ORDER BY Total_Wickets DESC;
-- 16  Batsmen Only
SELECT *
FROM IPL_2025_Stats
WHERE Category='Batsman';
-- 17  Bowlers Only
SELECT *
FROM IPL_2025_Stats
WHERE Category='Bowler';
-- 18 All-Rounders Only
SELECT *
FROM IPL_2025_Stats
WHERE Category='All-Rounder';
-- 19  Players Scoring More Than 600 Runs
SELECT Player_Name,Runs_Scored
FROM IPL_2025_Stats
WHERE Runs_Scored > 600;

-- 20  Players Taking More Than 20 Wickets
SELECT Player_Name,Wickets_Taken
FROM IPL_2025_Stats
WHERE Wickets_Taken > 20;

-- 21 – Count Players Team-wise
SELECT Team,
COUNT(*) AS Players
FROM IPL_2025_Stats
GROUP BY Team;

-- 22 Average Strike Rate Team-wise
SELECT Team,
AVG(Strike_Rate) AS Avg_SR
FROM IPL_2025_Stats
GROUP BY Team;

-- 23 Highest Strike Rate
SELECT Player_Name,Strike_Rate
FROM IPL_2025_Stats
ORDER BY Strike_Rate DESC
LIMIT 1;

-- 24 Team Spending
SELECT Team,
SUM(Salary) AS Total_Spending
FROM IPL_2025_Stats
GROUP BY Team;

-- 25 Display Players Ranked by Runs (Window Function)
SELECT Player_Name,
Runs_Scored,
RANK() OVER(ORDER BY Runs_Scored DESC) AS Run_Rank
FROM IPL_2025_Stats;