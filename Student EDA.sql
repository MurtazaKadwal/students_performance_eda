create database students;

use students;

select * from exam;

-- Q1) What is the average exam score based on different ranges of hours studied (e.g., low, medium, high)?

select
	case
		when hours_studied < 3 then "Low"
        when hours_studied between 3 and 6 then "Medium"
        else "High"
	end as hours_category,
    round(avg(exam_score),1) as avg_exam_score
from exam
group by hours_category
order by avg_exam_score desc;

-- Q2) How does attendance impact the avg exam score accross students?

select
	attendance,
    round(avg(exam_score),1) as avg_exam_score
from exam
group by attendance
order by avg_exam_score desc;


-- Q3) What is the relation between the previous score and current exam score

SELECT 
    CASE 
        WHEN Previous_Scores < 50 THEN 'Low'
        WHEN Previous_Scores BETWEEN 50 AND 75 THEN 'Medium'
        ELSE 'High'
    END AS previous_score_category,
    
    AVG(Exam_Score) AS avg_exam_score

FROM exam

GROUP BY previous_score_category
ORDER BY avg_exam_score DESC; 


-- Q4) How does motivation level affect students avg score?

select 
	motivation_level,
    round(avg(exam_score)) as avg_exam_score
from exam
group by motivation_level
order by avg_exam_score desc;

-- Q5) How does parents involment impact students performance in exam

select 
	parental_involvement,
    round(avg(previous_scores)) as avg_previous_scores,
    round(avg(exam_score)) as avg_exam_scores
from exam
group by parental_involvement
order by avg_exam_scores desc;


-- Q6) How does sleep Schedule affect students perfomance in exam

select
	sleep_hours,
    round(avg(previous_scores)) as avg_prev_score,
    round(avg(exam_score)) as avg_exam_score
from exam
group by sleep_hours
order by avg_exam_score desc;


-- Q7) Does teacher quality affect the students performance in exam?

select
	teacher_quality,
    round(avg(previous_scores)) as avg_prev_score,
    round(avg(exam_score)) as avg_exam_score
from exam
group by teacher_quality
order by avg_exam_score desc;
 
-- Q8 Is there a difference in performance in exam due to acces to resourse?

select
	access_to_resources,
    round(avg(previous_scores)) as avg_prev_score,
    round(avg(exam_score)) as avg_exam_score
from exam
group by access_to_resources
order by avg_exam_score desc;








