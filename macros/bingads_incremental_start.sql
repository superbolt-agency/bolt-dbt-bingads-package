{#- Incremental window start for the reporting models: the start of the year containing (max date - lookback), minus
    6 days so the week that spans New Year is read whole. An empty target (max date NULL) rebuilds everything. -#}
{%- macro bingads_incremental_start() -%}
coalesce(dateadd(day, -6, date_trunc('year', (select dateadd(day,-{{ var('bingads_lookback_days', 31) }},max(date)) from {{ this }}))::date), '1900-01-01'::date)
{%- endmacro -%}
