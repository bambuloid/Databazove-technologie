SELECT customerid, customername, contactname, city, country
FROM {{ ref('stg_customers') }}