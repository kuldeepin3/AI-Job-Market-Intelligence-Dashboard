CREATE DATABASE IF NOT EXISTS ai_job_market;
USE ai_job_market;

-- =========================
-- Companies
-- =========================
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company VARCHAR(255) NOT NULL
);

-- =========================
-- Locations
-- =========================
CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    location VARCHAR(255) NOT NULL
);

-- =========================
-- Categories
-- =========================
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category VARCHAR(255) NOT NULL
);

-- =========================
-- Skills
-- =========================
CREATE TABLE skills (
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL
);

-- =========================
-- Jobs
-- =========================
CREATE TABLE jobs (

    id VARCHAR(50) PRIMARY KEY,

    title VARCHAR(255) NOT NULL,

    company_id INT,

    location_id INT,

    category_id INT,

    salary_min DECIMAL(12,2),

    salary_max DECIMAL(12,2),

    average_salary DECIMAL(12,2),

    contract_type VARCHAR(50),

    contract_time VARCHAR(50),

    posted_date DATETIME,

    description TEXT,

    job_url TEXT,

    search_role VARCHAR(100),

    CONSTRAINT fk_company
        FOREIGN KEY (company_id)
        REFERENCES companies(company_id),

    CONSTRAINT fk_location
        FOREIGN KEY (location_id)
        REFERENCES locations(location_id),

    CONSTRAINT fk_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)

);

-- =========================
-- Job Skills
-- =========================
CREATE TABLE job_skills (

    job_id VARCHAR(50),

    skill_id INT,

    PRIMARY KEY(job_id, skill_id),

    CONSTRAINT fk_job
        FOREIGN KEY(job_id)
        REFERENCES jobs(id),

    CONSTRAINT fk_skill
        FOREIGN KEY(skill_id)
        REFERENCES skills(skill_id)

);