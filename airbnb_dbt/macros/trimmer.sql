{% macro trimmer(column_name, node) %}
    LOWER(TRIM({{ column_name }}))
{% endmacro %}