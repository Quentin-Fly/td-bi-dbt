{{ config(
    materialized='table',
    post_hook="ALTER TABLE {{ this }} ADD CONSTRAINT PK_ID_Commande PRIMARY KEY(ID_Commande)"
) }}

SELECT
    order_id        AS ID_Commande,
    order_priority  AS Priorite,
    order_date      AS Date_Commande,
    ship_date       AS Date_Expedition,
    ship_mode       AS Mode_Expedition
FROM {{ source("supermarket","SUPERMARKET") }}