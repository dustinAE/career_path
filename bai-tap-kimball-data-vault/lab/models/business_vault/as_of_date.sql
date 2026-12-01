select distinct _loaded_at as AS_OF_DATE from {{ ref('stg_crm__customers') }}

