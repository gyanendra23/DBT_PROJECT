{% macro calculate_revenue(quantity, price) %}

    Round({{ quantity }} * {{ price }},2)

{% endmacro %}