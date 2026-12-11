create function dbo.fn_region_filter(@region VARCHAR(50))
returns table 
with schemabinding 
as
return select 1 as result 
from dbo.emp_region_map as m
where m.region = @region
      and m.user_name = user_name();

GO