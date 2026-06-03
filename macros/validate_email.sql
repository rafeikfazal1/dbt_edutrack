{% macro validate_email(columnname) %}
    POSITION ( '@' IN {{columnname}} ) > 0
{% endmacro %}