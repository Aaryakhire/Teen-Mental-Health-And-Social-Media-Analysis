CREATE DATABASE social_media_mental_health
use social_media_mental_health;

select * from teen_mental_health_dataset;

-- Check null values 
SELECT *
FROM teen_mental_health_dataset
WHERE age IS NULL
   OR gender IS NULL
   OR daily_social_media_hours IS NULL
   OR platform_usage IS NULL
   OR sleep_hours IS NULL
   OR screen_time_before_sleep IS NULL
   OR academic_performance IS NULL
   OR physical_activity IS NULL
   OR social_interaction_level IS NULL
   OR stress_level IS NULL
   OR anxiety_level IS NULL
   OR addiction_level IS NULL
   OR depression_label IS NULL;
   
-- Add Age_Category  Culumn
alter table teen_mental_health_dataset
add Age_Category varchar(20);

select max(age) 
from teen_mental_health_dataset;

select min(age) 
from teen_mental_health_dataset;

-- Create age categories for further analysis
UPDATE teen_mental_health_dataset
SET Age_Category =
CASE
    WHEN age BETWEEN 13 AND 15 THEN 'Early Teen'
    WHEN age BETWEEN 16 AND 18 THEN 'Late Teen'
    WHEN age BETWEEN 19 AND 25 THEN 'Young Adult'
END;

-- Age category with highest average social media hours
select 
age_category,
avg(daily_social_media_hours) as Average_Social_Media_Hours
from teen_mental_health_dataset
group by age_category
order by Average_Social_Media_Hours desc;

-- Most common social interaction level
select 
social_interaction_level,count(*) as Total_count
from teen_mental_health_dataset
group by social_interaction_level
order by Total_count desc;

-- Avg screen time before sleep
select 
avg(screen_time_before_sleep) as Average_Screen_Time_Before_Sleep
from teen_mental_health_dataset;

-- Gender with higher  average social media hours
select 
gender,
avg(daily_social_media_hours) as Average_Social_Media_Hours
from teen_mental_health_dataset
group by gender
order by Average_Social_Media_Hours desc;

-- Gender with higher stress level
select
gender,
avg(stress_level) as Average_Stress_Level
from teen_mental_health_dataset
group by gender
order by Average_Stress_Level desc;

-- Most commonly used social media platform
select platform_usage,count(*) as Total_count
from teen_mental_health_dataset
group by platform_usage
order by Total_count desc
limit 1;

-- Age category has least social interaction
select 
Age_Category,
avg(
case
when social_interaction_level= 'low' then 1
when social_interaction_level= 'medium' then 2
when social_interaction_level= 'high' then 3
end
 )
 as average_social_interaction_level
from teen_mental_health_dataset
group by Age_Category
order by average_social_interaction_level;

-- Age category with their average stress levels
select 
Age_Category,
avg(stress_level) as average_stress_level
from teen_mental_health_dataset
group by Age_Category
order by average_stress_level;











































