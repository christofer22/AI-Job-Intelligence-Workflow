-- AI Job Intelligence Workflow
-- PostgreSQL views for the Power BI job-tracking dashboard.
-- Prerequisite: the public.jobs_raw table must already exist and contain
-- the columns referenced below. No database credentials are included.

CREATE OR REPLACE VIEW vw_skills_gap AS
-- missing_skills se guarda como texto JSON (ej: ["Tableau","Azure, nivel básico"]).
-- Leerlo como JSON evita partir en dos una skill que contiene comas.
SELECT
    j.url, j.title, j.company, j.avg_score,
    TRIM(s.skill) AS skill_faltante
FROM jobs_raw j,
     LATERAL jsonb_array_elements_text(j.missing_skills::jsonb) AS s(skill)
WHERE j.missing_skills IS NOT NULL
  AND j.missing_skills LIKE '[%'
  AND j.missing_skills <> '[]';


SELECT * FROM vw_skills_gap;

CREATE OR REPLACE VIEW vw_job_tracker AS
select
	id,
    url,
    title,
    company,
    location,
    seniority,
    employment_type,
    industry,
    description,
    created_at::date AS fecha,

    skill_match,
    tools_match,
    experience_match,
    education_match,
    avg_score,

    missing_skills,

    salary,
    (salary IS NOT NULL) AS tiene_salario,

    cv_generated,
    cv_google_doc_url,
    cv_job_title,
    cv_company,
    cv_status

FROM jobs_raw;


select * from vw_job_tracker;
