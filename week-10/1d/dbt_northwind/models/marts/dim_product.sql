SELECT
    p.productid,
    p.productname,
    p.unit,
    p.price,
    c.categoryname,
    s.suppliername,
    s.country AS suppliercountry
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_categories') }} c ON c.categoryid = p.categoryid
LEFT JOIN {{ ref('stg_suppliers') }}  s ON s.supplierid = p.supplierid