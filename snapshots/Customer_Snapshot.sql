{% snapshot customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='ID',
        strategy='check',
        check_cols=['Education']
    )
}}

SELECT
    ID,
    Education
FROM {{ ref('stg_customers_demo') }}

{% endsnapshot %}