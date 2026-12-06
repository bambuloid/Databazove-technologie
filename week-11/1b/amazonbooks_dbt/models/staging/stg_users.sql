SELECT
    TRIM(user_id)::INT AS user_id,
    NULLIF(TRIM(f_name), '') AS first_name,
    NULLIF(TRIM(l_name), '') AS last_name,
    CASE
        WHEN TRIM(age) ~ '^[0-9]+$' AND TRIM(age)::INT BETWEEN 1 AND 120 THEN TRIM(age)::INT
    END AS age,
    CASE UPPER(LEFT(TRIM(gender), 1))
        WHEN 'M' THEN 'M'
        WHEN 'F' THEN 'F'
        ELSE 'U'
    END AS gender,
    NULLIF(TRIM(occupation_id), '')::INT AS occupation_id,
    NULLIF(TRIM(education_id), '')::INT AS education_id
FROM {{ source('bronze', 'users') }}