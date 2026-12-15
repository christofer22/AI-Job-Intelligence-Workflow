# 🚀 AI Job Intelligence Workflow

### From Job Discovery to AI-Powered CV Optimization

An end-to-end automation solution that transforms job searching into a structured, intelligent and data-driven process using **n8n, OpenAI, Apify, PostgreSQL, SQL and Power BI**.

The system automatically collects job opportunities, evaluates candidate-job compatibility using Artificial Intelligence, identifies missing skills and generates tailored CVs for relevant positions.

<p align="center">
  <img src="https://img.shields.io/badge/n8n-Automation-orange?style=for-the-badge&logo=n8n" />
  <img src="https://img.shields.io/badge/OpenAI-AI%20Integration-412991?style=for-the-badge&logo=openai" />
  <img src="https://img.shields.io/badge/Apify-Data%20Extraction-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/PostgreSQL-Database-316192?style=for-the-badge&logo=postgresql" />
  <img src="https://img.shields.io/badge/SQL-Analytics-lightgrey?style=for-the-badge&logo=postgresql" />
  <img src="https://img.shields.io/badge/Power%20BI-Data%20Visualization-F2C811?style=for-the-badge&logo=powerbi" />
</p>

---

## 🎯 Project Overview

Finding relevant job opportunities and adapting a CV for every application can be repetitive and time-consuming.

This project automates that process through an integrated workflow that connects data extraction, Artificial Intelligence, database management and Business Intelligence.

### Main Objectives

- 🔎 Automatically collect job opportunities from LinkedIn.
- 🤖 Evaluate candidate-job compatibility using OpenAI.
- 🧠 Analyze skills, experience, education and technical requirements.
- 📊 Identify missing skills and competency gaps.
- 🎯 Prioritize opportunities based on compatibility scores.
- 📄 Generate customized CVs for selected opportunities.
- 🗄️ Centralize processed information in PostgreSQL.
- 📈 Monitor job opportunities and results through Power BI.

The main goal is to demonstrate how Workflow Automation, Generative AI, SQL and Business Intelligence can work together to solve a real-world problem.

---

## 🆕 What's New — v2 (December 2026)

| Area | Before | Now |
|---|---|---|
| Job search | 1 LinkedIn search | 3 searches (Analyst, Business Analyst, remote Data Analyst), ~30 postings per run |
| Pre-score | Generic keyword match | Word-boundary rules aligned with the current profile (Chile / remote, no tools the candidate does not use) |
| Repeated postings | Re-evaluated (and paid for) every day | Postings analysed in the last 60 days are skipped before calling the LLM |
| AI output | Invalid evaluations could reach the database | Only validated evaluations are stored |
| Scoring | Simple average | Weighted average: skills 35%, tools 30%, experience 25%, education 10% |
| CV data | Joined by position (could mix scores between jobs) | Joined by the stored job row |
| Models | `gpt-5-nano` (retired by OpenAI) | `gpt-6-luna` with `reasoning_effort: none` |
| CV format | Could spill to 2 pages | One page guaranteed, clickable LinkedIn / GitHub / Portfolio links |
| CV headline | Fixed | Tailored to each job, truthful title only (no invented roles or seniority) |
| Schedule | Server timezone | `America/Santiago`, daily at 22:00 |
| Skills gap SQL view | Split skills by comma | Parses the stored JSON array |

---

## 🏗️ System Architecture

The solution is organized into three main stages:

### 1. 🔎 Job Extraction & Data Processing

- Scheduled daily execution using n8n.
- Job posting extraction from LinkedIn using Apify.
- Candidate CV input and processing.
- Data cleaning and standardization.
- Duplicate removal and initial job prioritization.

### 2. 🤖 AI-Powered Analysis

- OpenAI evaluates job requirements against candidate information.
- Compatibility scoring based on skills, tools, experience and education.
- Identification of missing skills.
- Structured output validation.
- Storage of evaluation results in PostgreSQL.

### 3. 📄 CV Generation & Reporting

- Filter opportunities with an average compatibility score of 70 or higher (up to 10 per run).
- AI-powered CV customization for selected positions, with a job-tailored headline.
- One-page HTML layout with clickable LinkedIn, GitHub and Portfolio links.
- HTML-to-document conversion.
- Automated Google Docs generation and Google Drive export.
- CV status tracking in PostgreSQL.
- Analytical SQL views connected to Power BI.

### 📌 Architecture Diagram

![AI Job Intelligence Workflow Architecture](images/diagrama_n8n_en.png)

---

## ⚙️ Automation Workflow — n8n

The automation is orchestrated through n8n, connecting external services, APIs, AI models and database operations.

![n8n Automation Workflow](images/imagen_n8n.png)

### Workflow Components

| Component | Responsibility |
|---|---|
| Schedule Trigger | Executes the workflow automatically |
| Apify | Extracts LinkedIn job postings |
| Data Transformation | Cleans and structures job information |
| Seen Jobs Check | Skips postings already analysed in the last 60 days |
| OpenAI | Evaluates candidate-job compatibility |
| Validation | Checks AI-generated results and keeps only valid evaluations |
| PostgreSQL | Stores jobs and evaluation results |
| CV Generator | Creates customized CV documents |
| Google Drive API | Exports generated documents |
| Power BI | Visualizes processed information |

---

## 🧠 AI-Powered Job Matching

One of the main components of the project is the AI evaluation process.

OpenAI analyzes the relationship between the candidate profile and the requirements of each job opportunity.

### Evaluation Criteria

- Technical skills.
- Tools and technologies.
- Professional experience.
- Educational background.
- Job description requirements.

### Compatibility Scoring

Each opportunity receives a compatibility score.

The system uses this score to prioritize relevant opportunities and determine which positions should move forward to CV customization.

**Filtering rule:**

- 🟢 Average score ≥ 70: Eligible for CV generation (up to 10 per run).
- ⚪ Average score < 70: Retained for tracking and analysis.

The AI output is validated before being stored in the database.

An important design principle is that CV customization must use the candidate's actual background and experience, without inventing qualifications or professional achievements.

---

## 🗄️ Database & SQL Analytics

PostgreSQL acts as the central storage layer of the solution.

It stores the collected job opportunities, AI evaluation results, missing skills and CV generation status.

SQL is used to transform raw information into structured analytical datasets.

### Analytical Views

| SQL View | Purpose |
|---|---|
| `vw_job_tracker` | Tracks job opportunities, companies, compatibility scores and CV status |
| `vw_skills_gap` | Identifies missing skills across evaluated job opportunities |

These views provide a structured data source for Power BI reporting.

### SQL Analytical Example

```sql
SELECT *
FROM vw_job_tracker;
```

```sql
SELECT *
FROM vw_skills_gap;
```

### SQL & Database Screenshots

![PostgreSQL SQL Analytical Views](images/SQL.png)

---

## 📊 Power BI Dashboard

Power BI is used as the Business Intelligence layer, transforming the processed data into actionable insights.

The dashboard provides an overview of job opportunities, compatibility scores and CV generation status.

### Dashboard Features

- 📌 Job opportunity tracking.
- 🏢 Company and position analysis.
- 🎯 Average compatibility score.
- 🔍 Compatibility score filtering.
- 📄 Direct access to job postings.
- 📑 Access to generated CV documents.
- 📅 Date-based filtering.

### Dashboard Preview

![Power BI Job Tracking Dashboard](images/PBI.png)

The dashboard connects to the PostgreSQL analytical views, allowing the information generated by the automation to be explored visually.

---

## 📈 Real Execution Results

Results from a typical real run of the workflow:

| Processing Stage | Result |
|---|---:|
| Job postings collected | ~30 |
| Top-ranked postings evaluated by AI | 20 |
| Customized CVs generated (average score of 70 or higher) | up to 10 |

**Processing flow:**

`~30 Job Postings → Fast Ranking → 20 AI Evaluations → Average Score ≥ 70 → Up to 10 Customized CVs`

**Impact:** preparing each application went from 30–60 minutes to about 5 minutes.

---

## 🛠️ Setup Notes

1. Import `workflow/job_intelligence_workflow_public.json` into n8n.
2. Select your own credentials in each node: Google Docs / Google Drive, PostgreSQL, OpenAI and Apify (store the Apify token in an n8n credential, not in the URL).
3. Run `sql/job_intelligence_views_public.sql` in PostgreSQL to create the analytical views.
4. In **INPUT - Candidate CV**, point to your own CV in Google Docs. Edit the candidate links and default headline at the top of **GENERATE - CV HTML**.
5. In **OpenAI Chat Model1** (job evaluation), check that *Options → Extra Body* contains `{"reasoning_effort": "none"}`. It is required to use the structured output parser with `gpt-6-luna`; add it manually if your n8n version does not import it.
6. Check the timezone under *Workflow Settings* and publish the workflow.

---

## 🧰 Technology Stack

| Technology | Application |
|---|---|
| n8n | Workflow orchestration and automation |
| Apify | Job posting extraction |
| OpenAI API | AI-powered job matching and CV customization |
| PostgreSQL | Relational database and data storage |
| SQL | Data transformation and analytical views |
| Power BI | Dashboard development and reporting |
| Google Drive API | Automated document export |
| JavaScript | Data processing and workflow logic |

---

## 📁 Repository Structure

```text
AI-Job-Intelligence-Workflow/
│
├── images/
│   ├── diagrama_n8n_en.png
│   ├── imagen_n8n.png
│   ├── PBI.png
│   └── SQL.png
│
├── sql/
│   └── job_intelligence_views_public.sql
│
├── workflow/
│   └── job_intelligence_workflow_public.json
│
└── README.md
```

---

## 💡 Key Skills Demonstrated

This project brings together several technical and analytical competencies:

- **Workflow Automation:** Designing end-to-end automated processes using n8n.
- **Generative AI:** Integrating OpenAI into practical business workflows.
- **API Integration:** Connecting external services and extracting structured data.
- **Data Engineering:** Transforming, cleaning and organizing information.
- **Database Management:** Designing PostgreSQL storage and analytical views.
- **SQL Analytics:** Building queries and structured datasets for reporting.
- **Business Intelligence:** Developing interactive Power BI dashboards.
- **Process Optimization:** Reducing repetitive manual tasks through automation.

---

## 🚀 Project Status

**Current implementation includes:**

- [x] Automated job extraction.
- [x] Data transformation and standardization.
- [x] AI-powered job evaluation.
- [x] Candidate-job compatibility scoring.
- [x] Skills gap identification.
- [x] PostgreSQL data storage.
- [x] SQL analytical views.
- [x] Automated CV customization.
- [x] Google Drive document export.
- [x] Power BI database connection.
- [x] Job tracking dashboard.
- [x] Deduplication against previously analysed postings.
- [x] One-page CV with job-tailored headline and clickable links.

---

## 🔮 Future Improvements

Potential enhancements to extend the project:

- [ ] Expand job extraction to additional platforms.
- [ ] Implement historical compatibility score analysis.
- [ ] Add automated application status notifications and an error-alert workflow.
- [ ] Add application status (applied / interview / rejected) to turn the dashboard into a funnel.
- [ ] Develop advanced job recommendation algorithms.
- [ ] Track skill demand and labor market trends.
- [ ] Integrate additional analytics and performance metrics.

---

## 👨‍💻 About the Project

**Developed by Christofer Rivas**

Industrial Civil Engineer | Data Analytics | Business Intelligence | AI Automation

This project reflects my interest in combining data analytics, automation and Artificial Intelligence to build practical solutions for real-world business challenges.

🔗 **GitHub:** [github.com/christofer22](https://github.com/christofer22)

🔗 **LinkedIn:** [Connect with me on LinkedIn](https://www.linkedin.com/in/christofer-rivas/)

---

<p align="center">
  <b>Turning data into intelligence. Automating processes. Creating smarter solutions. 🚀</b>
</p>
