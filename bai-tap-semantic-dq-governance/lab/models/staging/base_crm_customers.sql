with source as (
        select * from {{ source('crm', 'customers') }}
  ),
  renamed as (
      select
          {{ adapter.quote("customer_id") }},
        {{ adapter.quote("full_name") }},
        {{ adapter.quote("email") }},
        {{ adapter.quote("phone") }},
        {{ adapter.quote("city") }},
        {{ adapter.quote("segment") }},
        {{ adapter.quote("birth_date") }},
        {{ adapter.quote("signup_date") }},
        {{ adapter.quote("updated_at") }},
        {{ adapter.quote("_loaded_at") }}

      from source
  )
  select * from renamed
    