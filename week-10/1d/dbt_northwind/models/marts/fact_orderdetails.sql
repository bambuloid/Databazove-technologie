SELECT
    or.orderdetailid,
    or.orderid,
    o.customerid,
    o.employeeid,
    o.shipperid,
    or.productid,
    CAST(TO_CHAR(o.orderdate, 'YYYYMMDD') AS integer) AS dateid,
    or.quantity,
    p.price                                            AS unitprice,
    or.quantity * p.price                              AS revenue
FROM {{ ref('stg_orderdetails') }} or
JOIN {{ ref('stg_orders') }}   o ON o.orderid = or.orderid
JOIN {{ ref('stg_products') }} p ON p.productid = or.productid