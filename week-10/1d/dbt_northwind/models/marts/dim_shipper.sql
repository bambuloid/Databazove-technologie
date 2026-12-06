SELECT shipperid, shippername
FROM {{ ref('stg_shippers') }}