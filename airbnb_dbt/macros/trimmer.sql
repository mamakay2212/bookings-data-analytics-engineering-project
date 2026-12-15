{% macro trimmer(column_name, node) %}
    UPPER(TRIM({{ column_name }}))
{% endmacro %}