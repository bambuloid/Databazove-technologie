SELECT
    TRIM(shipperid)::INT AS shipperid,
    TRIM(shippername)::VARCHAR(40) AS shippername,
    TRIM(phone)::VARCHAR(15) AS phone
FROM {{ source('bronze', 'shippers') }}