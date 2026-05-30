--------------------Q1
DECLARE
TODAY DATE :=sysdate;
TOMORROW TODAY%type ;
my_date date:=sysdate;
v_last_day date:=last_day(sysdate);
BEGIN
 TOMORROW:= TODAY+1;  
DBMS_OUTPUT.PUT_LINE('Hello World');
DBMS_OUTPUT.PUT_LINE('Tomorrow date is: '||TOMORROW);
DBMS_OUTPUT.PUT_LINE('Today date is: '||TODAY);
DBMS_OUTPUT.PUT_LINE('Today date is: '||to_char(my_date,'Month dd, yyyy'));
DBMS_OUTPUT.PUT_LINE('last day of this month '||v_last_day);
DBMS_OUTPUT.PUT_LINE(' month between '||MONTHS_BETWEEN(my_date+45,my_date));

END;

------------------------Q2

create TABLE countries(
    country_name VARCHAR2(50),
    median_age NUMBER(6, 2)
);
INSERT INTO countries VALUES ('Japan', 49.50);
INSERT INTO countries VALUES ('Jordan', 24.30);
INSERT INTO countries VALUES ('Germany', 45.70);

declare 
v_country_name countries.country_name%type;
v_median_age  countries.median_age%type ; 

CURSOR cur_countries IS
SELECT country_name, median_age FROM countries;

BEGIN
OPEN cur_countries;
LOOP
FETCH cur_countries INTO v_country_name, v_median_age;
EXIT WHEN cur_countries%NOTFOUND;
DBMS_OUTPUT.PUT_LINE(v_country_name||' '||v_median_age);
END LOOP;
CLOSE cur_countries;
END;
/

