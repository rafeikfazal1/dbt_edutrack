 select student_id,
        full_name as student_name,
         email,
         {{ validate_email('email') }} AS is_valid_email,
        city,
        country,
        cast(enrolment_date as date) as enrolment_date
from {{ source('raw', 'students') }}
