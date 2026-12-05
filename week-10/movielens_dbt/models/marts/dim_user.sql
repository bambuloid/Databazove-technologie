SELECT
    u.user_id,
    u.age,
    ag.age_group_name,
    u.gender,
    u.zip_code,
    o.occupation_name
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o
    ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_age_group') }} ag
    ON ag.age_group_id = u.age