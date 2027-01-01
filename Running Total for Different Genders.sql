select
gender,
day,
sum(score_points) 
over(partition by gender order by day,ctid rows between unbounded preceding and current row)
as total
from 
scores
