with mycte as
(
select  course_id,
        course_name,
        category,
        instructor_name,
        CAST(credits AS INT) AS credits,
        {{ cents_to_dollars('price_cents') }} AS price_dollars,
        updated_at
from raw_db.raw.courses
)
select  course_id,
        course_name,
        category,
        instructor_name,
        credits,
        price_dollars,
        case when price_dollars < 100 then 'Budget'
             when price_dollars < 150 then 'standard'
             else 'premium'
        end as price_tier,
        updated_at
from mycte
