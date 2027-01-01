{% macro title_key(column) %}
    REGEXP_REPLACE(
        NORMALIZE(REPLACE(LOWER({{ column }}), '&', 'and'), NFD),
        '[\u0300-\u036f]|[^[:alnum:]]',
        '',
        'g'
    )
{% endmacro %}