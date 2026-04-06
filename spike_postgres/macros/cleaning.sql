{% macro clean_employee_columns() %}
    id,
    upper(name) as name,
    department,
    salary,
    updated_at
{% endmacro %}

{% macro salary_category(salary_col) %}
    case 
        when {{ salary_col }} >= 50000 then 'High'
        when {{ salary_col }} >= 40000 then 'Medium'
        else 'Low'
    end
{% endmacro %}