with
    date_spine as (
        {{ 
            dbt_utils.date_spine(
                datepart = "day",
                start_date = "cast('2019-01-01' as date)",
                end_date = "cast('2030-01-01' as date)"
        )
        }}
    )

    , criar_datas as (
        select
            row_number() over(order by date_day asc) as pk_data
            , date_day as dt_data
            , year(date_day) as ano
            , month(date_day) as mes
            , day(date_day) as dia
            , dayofweek(date_day) as dia_semana
            , case
                when dayofweek(date_day) in (1, 7) then true
                else false
            end as is_final_de_semana
            , dayname(date_day) as nome_dia_semana
            , dayofmonth(date_day) as dia_mes
            , dayofyear(date_day) as dia_ano
            , quarter(date_day) as trimestre
            , year(date_day) || '-' || month(date_day) as ano_mes
            , year(date_day) || '-' || day(date_day) as ano_dia
            , year(date_day) || '-' || quarter(date_day) as ano_trimestre
        from date_spine
    )

select * from criar_datas

