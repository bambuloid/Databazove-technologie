SELECT
    TRIM(categoryid)::INT AS categoryid,
    TRIM(categoryname)
FROM {{ source('bronze', 'categories') }}