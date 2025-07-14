-- 45. Job Scheduling System

CREATE DATABASE job_scheduling;
USE job_scheduling;

CREATE TABLE jobs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    frequency VARCHAR(50)
);

CREATE TABLE job_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    job_id INT,
    run_time DATETIME,
    status ENUM('success', 'failure', 'pending'),
    FOREIGN KEY (job_id) REFERENCES jobs(id)
);

INSERT INTO jobs (name, frequency) VALUES
('Data Backup', 'daily'),
('Email Sender', 'hourly'),
('Log Cleaner', 'weekly');

INSERT INTO job_logs (job_id, run_time, status) VALUES
(1, '2025-07-12 02:00:00', 'success'),
(1, '2025-07-13 02:00:00', 'failure'),
(2, '2025-07-13 10:00:00', 'success'),
(2, '2025-07-13 11:00:00', 'success'),
(2, '2025-07-13 12:00:00', 'failure'),
(3, '2025-07-08 05:00:00', 'success');

SELECT 
    j.name AS job_name,
    MAX(l.run_time) AS last_run
FROM 
    job_logs l
JOIN 
    jobs j ON l.job_id = j.id
GROUP BY 
    j.id;

SELECT 
    j.name AS job_name,
    COUNT(CASE WHEN l.status = 'success' THEN 1 END) AS success_count,
    COUNT(CASE WHEN l.status = 'failure' THEN 1 END) AS failure_count,
    COUNT(CASE WHEN l.status = 'pending' THEN 1 END) AS pending_count
FROM 
    job_logs l
JOIN 
    jobs j ON l.job_id = j.id
GROUP BY 
    j.id;
