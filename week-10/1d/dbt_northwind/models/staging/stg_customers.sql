SELECT
    TRIM(customerid)::INT AS customerid,
    TRIM(customername)::VARCHAR(100) AS customername,
    TRIM(contactname)::VARCHAR(100) AS contactname,
    TRIM(address)::VARCHAR(120) AS address,
    TRIM(city)::VARCHAR(30) AS city,
    TRIM(postalcode)::VARCHAR(15) AS postalcode,
    TRIM(country)::VARCHAR(35) AS country
FROM {{ source('bronze', 'customers') }}