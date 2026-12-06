SELECT
    employeeid,
    firstname || ' ' || lastname AS employeename,
    birthdate
FROM {{ ref('stg_employees') }}