select
    {{ clean_employee_columns() }},
    {{ salary_category('salary') }} as salary_category
--employees_seed vaneko seeds/employees_seed    
from {{ ref('employees_seed') }}