{{
    config(
        materialized='incremental',
        unique_key='id',
        schema='bronze'
    )
}}

select * 
from dbt_postgres."employee"

--calls macros
{{ incremental_filter('updated_at') }}