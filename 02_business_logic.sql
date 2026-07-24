-- 1. İzin Onaylandığında Bakiyeden Düşen Trigger Fonksiyonu
CREATE OR REPLACE FUNCTION update_leave_balance()
RETURNS TRIGGER AS $$
DECLARE
    requested_days INT;
BEGIN
    IF NEW.status = 'Onaylandı' AND OLD.status = 'Bekliyor' THEN
        requested_days := (NEW.end_date - NEW.start_date) + 1;
        UPDATE leave_balances
        SET used_days = used_days + requested_days
        WHERE employee_id = NEW.employee_id 
          AND leave_type_id = NEW.leave_type_id
          AND leave_year = EXTRACT(YEAR FROM NEW.start_date);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_after_leave_approval
AFTER UPDATE ON leave_requests
FOR EACH ROW
EXECUTE FUNCTION update_leave_balance();


-- 2. Personel Departman/Ünvan Değişimini Kaydeden Audit Trigger'ı
CREATE OR REPLACE FUNCTION log_employee_changes() 
RETURNS TRIGGER AS $$
BEGIN
    IF OLD.title_id IS DISTINCT FROM NEW.title_id OR OLD.department_id IS DISTINCT FROM NEW.department_id THEN
        INSERT INTO employee_history(employee_id, old_title_id, new_title_id, old_department_id, new_department_id)
        VALUES (OLD.employee_id, OLD.title_id, NEW.title_id, OLD.department_id, NEW.department_id);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_employee_update
AFTER UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION log_employee_changes();


-- 3. İşe Alım ve Otomatik Bakiye Tanımlama Prosedürü
CREATE OR REPLACE PROCEDURE sp_onboard_employee(
    p_first_name VARCHAR,
    p_last_name VARCHAR,
    p_email VARCHAR,
    p_department_id INT,
    p_title_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_new_employee_id INT;
    v_current_year INT := EXTRACT(YEAR FROM CURRENT_DATE);
BEGIN
    INSERT INTO employees (first_name, last_name, email, hire_date, department_id, title_id)
    VALUES (p_first_name, p_last_name, p_email, CURRENT_DATE, p_department_id, p_title_id)
    RETURNING employee_id INTO v_new_employee_id;

    INSERT INTO leave_balances (employee_id, leave_type_id, leave_year, total_days, used_days)
    VALUES (v_new_employee_id, 1, v_current_year, 14, 0);
    
    COMMIT;
END;
$$;