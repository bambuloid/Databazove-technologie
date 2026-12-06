SELECT
    TRIM(employeeid)::INT AS employeeid,
    TRIM(lastname)::VARCHAR(30) AS lastname,
    TRIM(firstname)::VARCHAR(30) AS firstname,
    TRIM(birthdate)::DATE AS birthdate,
    TRIM(photo)::VARCHAR(255) AS photo,
    TRIM(notes)::TEXT AS notes
FROM {{ source('bronze', 'employees') }}