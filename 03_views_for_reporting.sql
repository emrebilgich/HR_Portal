-- 1. Kapsamlı Çalışan Rehberi
CREATE OR REPLACE VIEW vw_employee_directory AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    d.department_name,
    jt.title_name,
    e.hire_date,
    e.is_active
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN job_titles jt ON e.title_id = jt.title_id;

-- 2. İzin Bakiye Özetleri
CREATE OR REPLACE VIEW vw_leave_balances_summary AS
SELECT 
    e.first_name || ' ' || e.last_name AS full_name,
    d.department_name,
    lt.type_name AS leave_type,
    lb.leave_year,
    lb.total_days,
    lb.used_days,
    lb.remaining_days
FROM leave_balances lb
JOIN employees e ON lb.employee_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id
JOIN leave_types lt ON lb.leave_type_id = lt.leave_type_id;

-- 3. Proje Ekipleri Dağılımı
CREATE OR REPLACE VIEW vw_project_teams AS
SELECT 
    p.project_name,
    p.status,
    e.first_name || ' ' || e.last_name AS employee_name,
    d.department_name
FROM projects p
JOIN employee_projects ep ON p.project_id = ep.project_id
JOIN employees e ON ep.employee_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id;

-- 4. Departman Bazlı Çalışan Sayısı
CREATE OR REPLACE VIEW vw_department_headcount AS
SELECT 
    d.department_name, 
    COUNT(e.employee_id) AS calisan_sayisi 
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;