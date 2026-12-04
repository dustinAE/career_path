with source as (
        select * from {{ source('erp', 'products') }}
  ),
  renamed as (
      select
          {{ adapter.quote("product_id") }},
        {{ adapter.quote("product_name") }},
        {{ adapter.quote("category") }},
        {{ adapter.quote("brand") }},
        {{ adapter.quote("list_price") }},
        {{ adapter.quote("unit_cost") }},
        {{ adapter.quote("_loaded_at") }}

      from source
  )
  select * from renamed
    