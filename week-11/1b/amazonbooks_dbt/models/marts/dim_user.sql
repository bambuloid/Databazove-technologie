SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    CASE
        WHEN u.age IS NULL THEN 'Unknown'
        WHEN u.age < 18 THEN 'Under 18'
        WHEN u.age < 25 THEN '18-24'
        WHEN u.age < 35 THEN '25-34'
        WHEN u.age < 45 THEN '35-44'
        WHEN u.age < 55 THEN '45-54'
        WHEN u.age < 65 THEN '55-64'
        ELSE '65+'
    END AS age_group,
    u.gender,
    COALESCE(o.occupation_id, -1) AS occupation_id,
    COALESCE(e.education_id, -1) AS education_id
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('sdim_occupation') }} o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('sdim_education') }} e ON e.education_id = u.education_id

UNION ALL

SELECT -1, 'Unknown', 'Unknown', NULL, 'Unknown', 'U', -1, -1
