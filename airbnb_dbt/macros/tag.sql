{% macro tag(column_name) %}
    CASE WHEN {{ column_name }} < 100 THEN 'Low'
         WHEN {{ column_name }} < 250 THEN 'Medium'
         ELSE 'High'
    END
{% endmacro %}