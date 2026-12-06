SELECT
    TRIM(orderid)::INT AS orderid,
    TRIM(customerid)::INT AS customerid,
    TRIM(employeeid)::INT AS employeeid,
    TRIM(orderdate)::DATE AS orderdate,
    TRIM(shipperid)::INT AS shipperid
FROM {{ source('bronze', 'orders') }}