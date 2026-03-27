{{config(materialized='Commande')}}

SELECT
    order_id        AS ID_Commande,
    order_priority  AS Priorie,
    order_date      AS Date_Commande,
    ship_date       AS Date_Expedition,
    ship_mode       AS Mode_Expedition,
FROM {{source("supermarket","SUPERMARKET")}}