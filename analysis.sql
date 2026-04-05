Select plan,sum(price) as total_revenue from Subscriptions
group by plan                         -- Which subscription plan generates highest revenue?
order by total_revenue DESC limit 1;

select country,count(*) as total_users from users
group by country                    -- Which countries have the most users?
order by total_users desc limit 5; 

select m.title,count(*) as watch_count
from movies m                -- Top 5 most watched movies
join WatchHistory w 
on m.movie_id = w.movie_id
group by title 
order by watch_count desc limit 5;

SELECT g.genre_name, COUNT(*) AS total_views
FROM WatchHistory w                     -- Most popular genres (based on watch count)
JOIN MovieGenres mg ON w.movie_id = mg.movie_id
JOIN Genres g ON mg.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY total_views DESC;

select user_id,avg(watch_duration) as avg_watch_time
from WatchHistory 
group by user_id                  -- Average watch time per user
order by avg_watch_time desc;

select monthname(signup_date) as month, count(*) as total_users from users
group by month                     -- Monthly user growth
order by total_users desc;     

SELECT 
COUNT(*) * 1.0 / (SELECT COUNT(*) FROM Users) AS churn_rate
FROM Subscriptions           -- Churn rate (users who didn’t renew)
WHERE end_date < '2024-09-01';



SELECT d.director_name, avg(r.rating) AS avg_rating
FROM Directors d 
JOIN MovieDirectors md ON d.director_id = md.director_id
join UserRatings r ON md.movie_id = r.movie_id   -- Top directors by average rating
GROUP BY Director_name
ORDER BY avg_rating DESC;

SELECT user_id, COUNT(*) AS total_watches
FROM WatchHistory
GROUP BY user_id                -- Most active users (by watch count)
ORDER BY total_watches DESC
LIMIT 5;

select user_id , sum(price) as total_spent from Subscriptions
GROUP by user_id                           -- Revenue per user (ARPU)
order by total_spent desc 
limit 10;

SELECT g.genre_name, AVG(r.rating) AS avg_rating
FROM MovieGenres mg
JOIN Genres g ON mg.genre_id = g.genre_id           -- Genre-wise average rating 
JOIN UserRatings r ON mg.movie_id = r.movie_id
GROUP BY g.genre_name
ORDER BY avg_rating DESC;

SELECT monthname(watch_date) AS month, COUNT(*) AS views
FROM WatchHistory             -- Peak watching month
GROUP BY month
ORDER BY views DESC;                    

SELECT user_id, COUNT(distinct movie_id) AS unique_movies
FROM WatchHistory   -- Repeat watchers (loyal users)
GROUP BY user_id
HAVING COUNT(*) > 1;


select d.device_type ,count(*) as usage_count
FROM WatchHistory w                              -- Device usage analysis
JOIN Devices d ON w.device_id = d.device_id
GROUP BY d.device_type
ORDER BY usage_count DESC;
