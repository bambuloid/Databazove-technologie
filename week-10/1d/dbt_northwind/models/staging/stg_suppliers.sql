SELECT
    TRIM(supplierid)::INT AS supplierid,
    TRIM(suppliername)::VARCHAR(100) AS suppliername,
    TRIM(contactname)::VARCHAR(50) AS contactname,
    TRIM(address)::VARCHAR(120) AS address,
    TRIM(city)::VARCHAR(30) AS city,
    TRIM(postalcode)::VARCHAR(15) AS postalcode,
    TRIM(country)::VARCHAR(35) AS country,
    TRIM(phone)::VARCHAR(15) AS phone
FROM {{ source('bronze', 'suppliers') }}