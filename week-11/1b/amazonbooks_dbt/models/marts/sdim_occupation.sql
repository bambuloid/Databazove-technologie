SELECT occupation_id, occupation_name
FROM {{ ref('stg_occupations') }}

UNION ALL

SELECT -1, 'Unknown'