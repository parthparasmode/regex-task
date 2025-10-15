
--SOME REGEX QUERIES--

select * from sales where order_date::text ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$';

select * from sales where order_id ~ '^(CA|US)-[0-9]{4}-[0-9]{6}$';

select * from sales where ship_date::text ~'^(20)(16|17)-[0-9]{2}-[0-9]{2}$';

select * from sales where extract(year from ship_date) in ('2013','2016');

select * from sales where cust_id ~* '^(A|b)(c|Z)-\d{5}$';

select * from sales where cust_id ~ '^(cg-12520|dv-13045|so-20335|bh-11710|je-15745)$';

select * from sales where product_id ~* '^(fur|off|tec)-(ac|pa|fu)-\d{8}$';

select * from sales where product_id ~ '^(OFF)-(ST|LA)-[0-9]{8}$';

select * from sales where sales::text ~'^[0.0-9.9]{6}$';

select * from sales where qty::text ~ '^[0-5]{1}$';

select * from sales where discount::text ~ '^[0.0-1.9]{1}$';

select * from sales where profit::text ~ '^[000.000-999.999]{6}$';

select * from sales where ship_mode ~* '^(first class|second class)$';

select * from customer where cust_id ~* '^(Aa|dv|im|pk)-[0-5]{5}$';

select * from customer where cust_id ~ '^(AA|BH)-[0-9]{5}$';

select * from customer where segment ~ '^(Consumer|Home Office)$';

select * from customer where age::text ~ '^[0-3]{2}$'

select * from customer where city ~* '^(new york city)$';

select * from customer where state ~* '^(Henderson|Florida|California|Washington)$';

select * from customer where postal_code::text ~ '^[0-9]{5}$';

select * from customer where region ~* '^(east|west)$';

select * from product where product_id ~ '^(FUR|OFF|TEC)-(BO|LA|AR)-[0-9]{8}$';

select * from product where category ~* '^(office supplies|furniture)$';

select * from product where sub_category ~* '^(phones)$';

select * from product where product_name ~* '^(iOttie XL Car Mount|newell 322|newell 341)$';
