SET SERVEROUTPUT ON;

DECLARE
    TODAY       DATE := SYSDATE;
    TOMORROW    TODAY%TYPE; 
    my_date     DATE := SYSDATE;
    v_last_day  DATE;
    v_future_date DATE;
    v_months      NUMBER(5, 2);
BEGIN
    
    TOMORROW := TODAY + 1;
    
    DBMS_OUTPUT.PUT_LINE('Hello World');
    DBMS_OUTPUT.PUT_LINE('Today is: ' || TO_CHAR(TODAY, 'DD-MON-YYYY'));
    DBMS_OUTPUT.PUT_LINE('Tomorrow is: ' || TO_CHAR(TOMORROW, 'DD-MON-YYYY'));
    
    DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
    
    DBMS_OUTPUT.PUT_LINE('Formatted Date: ' || TO_CHAR(my_date, 'Month DD, YYYY'));
    
    v_last_day := LAST_DAY(my_date);
    DBMS_OUTPUT.PUT_LINE('Last Day of this Month: ' || TO_CHAR(v_last_day, 'Month DD, YYYY'));
    
    DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
    
  
    v_future_date := my_date + 45;
    
    v_months := MONTHS_BETWEEN(v_future_date, my_date);
    
    DBMS_OUTPUT.PUT_LINE('Date after 45 days: ' || TO_CHAR(v_future_date, 'Month DD, YYYY'));
    DBMS_OUTPUT.PUT_LINE('Number of months between the two dates: ' || v_months);
    
END;
/