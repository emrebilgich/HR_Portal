-- Temel Veriler
INSERT INTO departments (department_name) VALUES ('Bilgi Teknolojileri (IT)'), ('İnsan Kaynakları'), ('Finans ve Muhasebe');
INSERT INTO job_titles (title_name, description) VALUES ('Kıdemli Yazılımcı', 'Proje geliştirme'), ('İK Uzmanı', 'Personel süreçleri'), ('Finans Müdürü', 'Bütçe planlama');
INSERT INTO leave_types (type_name, is_paid, default_days) VALUES ('Yıllık İzin', TRUE, 14), ('Hastalık İzni', TRUE, 5), ('Mazeret İzni', FALSE, 3);
INSERT INTO projects (project_name, start_date, end_date) VALUES ('Yeni İK Portalı', '2024-01-01', '2024-12-31'), ('Finansal Raporlama Modülü', '2024-03-01', '2024-08-01');

-- Yöneticiler
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, title_id) VALUES 
('Ahmet', 'Yılmaz', 'ahmet.yilmaz@hrportal.com', '2020-01-15', 1, 1),
('Ayşe', 'Kaya', 'ayse.kaya@hrportal.com', '2019-06-20', 2, 2),
('Mehmet', 'Demir', 'mehmet.demir@hrportal.com', '2018-11-05', 3, 3);

-- 50 Personel Verisi
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, title_id, manager_id) VALUES
('Caner', 'Aydın', 'caner.aydin@hrportal.com', '2021-02-10', 1, 1, 1),
('Elif', 'Yıldız', 'elif.yildiz@hrportal.com', '2022-03-15', 1, 1, 1),
('Burak', 'Şahin', 'burak.sahin@hrportal.com', '2020-05-12', 1, 1, 1),
('Zeynep', 'Çelik', 'zeynep.celik@hrportal.com', '2023-01-20', 2, 2, 2),
('Murat', 'Öztürk', 'murat.ozturk@hrportal.com', '2019-11-01', 3, 3, 3),
('Selin', 'Arslan', 'selin.arslan@hrportal.com', '2022-08-14', 1, 1, 1),
('Emre', 'Acar', 'emre.acar@hrportal.com', '2021-09-01', 2, 2, 2),
('Gizem', 'Kılıç', 'gizem.kilic@hrportal.com', '2023-04-11', 3, 3, 3),
('Serkan', 'Özdemir', 'serkan.ozdemir@hrportal.com', '2020-02-28', 1, 1, 1),
('Büşra', 'Güneş', 'busra.gunes@hrportal.com', '2022-12-05', 2, 2, 2),
('Cem', 'Yılmazer', 'cem.yilmazer@hrportal.com', '2021-07-19', 3, 3, 3),
('Merve', 'Koç', 'merve.koc@hrportal.com', '2018-04-15', 1, 1, 1),
('Oğuz', 'Doğan', 'oguz.dogan@hrportal.com', '2023-06-01', 2, 2, 2),
('Derya', 'Aslan', 'derya.aslan@hrportal.com', '2020-10-10', 3, 3, 3),
('Kaan', 'Tekin', 'kaan.tekin@hrportal.com', '2022-01-08', 1, 1, 1),
('İrem', 'Yavuz', 'irem.yavuz@hrportal.com', '2021-11-20', 2, 2, 2),
('Volkan', 'Polat', 'volkan.polat@hrportal.com', '2019-03-30', 3, 3, 3),
('Ebru', 'Korkmaz', 'ebru.korkmaz@hrportal.com', '2023-02-14', 1, 1, 1),
('Onur', 'Özcan', 'onur.ozcan@hrportal.com', '2022-05-22', 2, 2, 2),
('Ezgi', 'Yücel', 'ezgi.yucel@hrportal.com', '2020-08-18', 3, 3, 3),
('Tarkan', 'Alkan', 'tarkan.alkan@hrportal.com', '2021-04-05', 1, 1, 1),
('Hande', 'Erçel', 'hande.ercel@hrportal.com', '2022-10-12', 2, 2, 2),
('Tolga', 'Sarı', 'tolga.sari@hrportal.com', '2019-12-01', 3, 3, 3),
('Pınar', 'Deniz', 'pinar.deniz@hrportal.com', '2023-03-03', 1, 1, 1),
('Uğur', 'Şen', 'ugur.sen@hrportal.com', '2020-06-25', 2, 2, 2),
('Beren', 'Saat', 'beren.saat@hrportal.com', '2021-08-14', 3, 3, 3),
('Kıvanç', 'Tatlı', 'kivanc.tatli@hrportal.com', '2018-09-09', 1, 1, 1),
('Hazal', 'Kaya', 'hazal.kaya@hrportal.com', '2022-04-17', 2, 2, 2),
('Aras', 'Bulut', 'aras.bulut@hrportal.com', '2020-01-11', 3, 3, 3),
('Cansu', 'Dere', 'cansu.dere@hrportal.com', '2023-07-20', 1, 1, 1),
('Barış', 'Arduç', 'baris.arduc@hrportal.com', '2021-01-15', 2, 2, 2),
('Elçin', 'Sangu', 'elcin.sangu@hrportal.com', '2019-05-05', 3, 3, 3),
('Engin', 'Akyürek', 'engin.akyurek@hrportal.com', '2022-09-01', 1, 1, 1),
('Demet', 'Özdemir', 'demet.ozdemir@hrportal.com', '2020-11-11', 2, 2, 2),
('Kubilay', 'Aka', 'kubilay.aka@hrportal.com', '2023-05-15', 3, 3, 3),
('Alperen', 'Duymaz', 'alperen.duymaz@hrportal.com', '2021-03-22', 1, 1, 1),
('Melisa', 'Şenolsun', 'melisa.senolsun@hrportal.com', '2022-02-18', 2, 2, 2),
('Furkan', 'Andıç', 'furkan.andic@hrportal.com', '2019-08-08', 3, 3, 3),
('Aybüke', 'Pusat', 'aybuke.pusat@hrportal.com', '2020-04-04', 1, 1, 1),
('Serenay', 'Sarıkaya', 'serenay.sarikaya@hrportal.com', '2023-08-01', 2, 2, 2),
('Kerem', 'Bürsin', 'kerem.bursin@hrportal.com', '2021-12-12', 3, 3, 3),
('Afra', 'Saraçoğlu', 'afra.saracoglu@hrportal.com', '2022-06-06', 1, 1, 1),
('Mert', 'Ramazan', 'mert.ramazan@hrportal.com', '2020-07-07', 2, 2, 2),
('Şevval', 'Sam', 'sevval.sam@hrportal.com', '2019-10-10', 3, 3, 3),
('Eda', 'Ece', 'eda.ece@hrportal.com', '2023-02-01', 1, 1, 1),
('Berk', 'Atan', 'berk.atan@hrportal.com', '2021-05-15', 2, 2, 2),
('Gülsim', 'Ali', 'gulsim.ali@hrportal.com', '2022-07-25', 3, 3, 3),
('Cihangir', 'Ceyhan', 'cihangir.ceyhan@hrportal.com', '2020-12-12', 1, 1, 1),
('Miray', 'Daner', 'miray.daner@hrportal.com', '2023-09-09', 2, 2, 2),
('Boran', 'Kuzum', 'boran.kuzum@hrportal.com', '2021-10-01', 3, 3, 3);

-- Proje Atamaları
INSERT INTO employee_projects (employee_id, project_id) VALUES (1, 1), (2, 1), (4, 2), (5, 2);

-- Bakiye Tanımlamaları
INSERT INTO leave_balances (employee_id, leave_type_id, leave_year, total_days, used_days)
SELECT employee_id, 1, EXTRACT(YEAR FROM CURRENT_DATE), 14, floor(random() * 10)::int 
FROM employees;