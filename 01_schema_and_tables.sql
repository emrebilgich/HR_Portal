-- Varsa eski tabloları temizle
DROP TABLE IF EXISTS employee_history CASCADE;
DROP TABLE IF EXISTS leave_requests CASCADE;
DROP TABLE IF EXISTS leave_balances CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS leave_types CASCADE;
DROP TABLE IF EXISTS job_titles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

-- 1. Departmanlar
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Ünvanlar
CREATE TABLE job_titles (
    title_id SERIAL PRIMARY KEY,
    title_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);

-- 3. İzin Tipleri
CREATE TABLE leave_types (
    leave_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    is_paid BOOLEAN DEFAULT TRUE, 
    default_days INT NOT NULL 
);

-- 4. Çalışanlar (manager_id ile Hiyerarşi içerir)
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    title_id INT REFERENCES job_titles(title_id),
    manager_id INT REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Projeler
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'Devam Ediyor'
);

-- 6. Personel-Proje Köprü Tablosu (Many-to-Many)
CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INT REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id) 
);

-- 7. İzin Bakiyeleri (Hesaplanan Sütun içerir)
CREATE TABLE leave_balances (
    balance_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    leave_type_id INT REFERENCES leave_types(leave_type_id),
    leave_year INT NOT NULL,
    total_days INT NOT NULL, 
    used_days INT DEFAULT 0, 
    remaining_days INT GENERATED ALWAYS AS (total_days - used_days) STORED,
    UNIQUE (employee_id, leave_type_id, leave_year)
);

-- 8. İzin Talepleri
CREATE TABLE leave_requests (
    request_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    leave_type_id INT REFERENCES leave_types(leave_type_id),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Bekliyor',
    request_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (end_date >= start_date) 
);

-- 9. Personel Geçmişi Log Tablosu
CREATE TABLE employee_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    old_title_id INT,
    new_title_id INT,
    old_department_id INT,
    new_department_id INT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);