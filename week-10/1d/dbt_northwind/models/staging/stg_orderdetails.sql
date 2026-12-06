SELECT
    TRIM(orderdetailid)::INT AS orderdetailid,
    TRIM(orderid)::INT AS orderid,
    TRIM(productid)::INT AS productid,
    TRIM(quantity)::INT AS quantity
FROM {{ source('bronze', 'orderdetails') }}