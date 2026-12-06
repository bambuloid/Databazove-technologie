SELECT
    TRIM(productid)::INT AS productid,
    TRIM(productname)::VARCHAR(40) AS productname,
    TRIM(supplierid)::INT AS supplierid,
    TRIM(categoryid)::INT AS categoryid,
    TRIM(unit)::TEXT AS unit,
    TRIM(price)::DECIMAL(10, 2) AS price
FROM {{ source('bronze', 'products') }}