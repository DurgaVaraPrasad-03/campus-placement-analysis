# Campus Placement Outcome Analysis | SQL, MySQL, Power BI

An end-to-end data analysis project that explores which student profiles are linked to better campus placement outcomes. Raw data was structured into relational tables in MySQL, analysed with SQL, and presented in a 3-page interactive Power BI dashboard.

## Business questions
- What share of students got placed overall?
- How do placement rates differ by specialisation, gender, work experience, degree type and MBA score?
- How do salaries differ across specialisations and work experience?
- Who are the top earners, and what do their profiles have in common?

## Dataset
- **Source:** Campus Recruitment dataset on Kaggle (search "Campus Recruitment" on kaggle.com).
- **Size:** 215 students, 15 columns.
- **Key fields:** gender, work experience, SSC/HSC/degree/MBA percentages, employability test score, specialisation, placement status and salary.
- Salary is available only for placed students. Salary values are as given in the dataset (treated as rupees per year in this project).
- The raw CSV is not included in this repo. Download it from Kaggle to reproduce the analysis.

## Tools
- **MySQL Workbench (MySQL 8):** database design, cleaning and analysis
- **SQL:** JOINs, GROUP BY, CASE WHEN, aggregations
- **Power BI Desktop:** data modelling, DAX measures, interactive dashboard

## Database design
The single CSV was imported into a staging table (`campus_raw`) and split into three related tables, linked on `sl_no`:

| Table | Contents |
|---|---|
| `students` | sl_no, gender, workex |
| `academics` | sl_no, ssc_p, hsc_p, hsc_s, degree_p, degree_t, etest_p, mba_p, specialisation |
| `placements` | sl_no, status, salary |

## Data cleaning
- Checked for duplicate student IDs, nulls and inconsistent text values.
- Confirmed that salary is empty only for students with status "Not Placed".
- Blank salary values were converted to NULL so averages are not distorted.

See `sql/01_cleaning.sql`.

## SQL analysis
Queries in `sql/02_analysis.sql` cover:
- Overall placement rate
- Placement rate by specialisation, gender, work experience and degree type
- Placement rate by MBA score band (CASE WHEN)
- Average, minimum and maximum salary by specialisation
- Effect of work experience on salary
- Top 10 earners and their profiles

## Power BI dashboard
**Page 1: Overview.** KPI cards (Total Students, Placed Students, Placement Rate %, Avg Salary), placement status donut chart, placement rate by specialisation, and slicers for specialisation, gender and work experience.

**Page 2: Student Profile.** Placement rate by work experience, gender, degree type and MBA score band.

**Page 3: Salary.** Average salary by specialisation and by work experience, MBA % vs salary scatter chart, and a Top 10 earners table.

DAX measures used: Total Students, Placed Students, Placement Rate %, Avg Salary, Median Salary, plus a calculated MBA Band column.

### Screenshots
![Overview](screenshots/01_overview.png)
![Student Profile](screenshots/02_student_profile.png)
![Salary](screenshots/03_salary.png)

## Key findings
- **148 of 215 students (68.84%) were placed.**
- **Mkt&Fin** students had a higher placement rate (79.17%) than **Mkt&HR** students (55.79%).
- Students **with work experience** had a placement rate of 86.49%, compared with 59.57% for those without.
- Males had a placement rate of 71.94% and females 63.16%.
- By MBA score band, placement rate was 79.17% for 70 and above, 69.09% for 60 to 69.9, and 65.43% below 60.
- Average salary of placed students was about 288.66K. Mkt&Fin averaged about 0.30M vs about 0.27M for Mkt&HR.
- Among the Top 10 earners, 9 were Mkt&Fin and 6 had work experience.

## Limitations
- Small dataset (215 students), so some groups (for example degree type "Others") are very small.
- Results show association, not cause.
- Salary averages cover placed students only and can be pulled up by a few high earners.
- The dataset has no dates, so time-based hiring metrics (such as time to hire) are not available.

## How to reproduce
1. Download the Campus Recruitment CSV from Kaggle.
2. Create a MySQL database and import the CSV into a table named `campus_raw` using the Table Data Import Wizard.
3. Run `sql/01_cleaning.sql` to create the `students`, `academics` and `placements` tables.
4. Run `sql/02_analysis.sql` for the analysis queries.
5. Open `powerbi/Campus_Placement_Dashboard.pbix` in Power BI Desktop. If the data source path breaks, re-point it to your exported CSV or MySQL database.

## Repository structure
```
campus-placement-analysis/
├── README.md
├── sql/
│   ├── 01_cleaning.sql
│   └── 02_analysis.sql
├── powerbi/
│   └── Campus_Placement_Dashboard.pbix
└── screenshots/
    ├── 01_overview.png
    ├── 02_student_profile.png
    └── 03_salary.png
```

## Author
Gandikota Durga Vara Prasad
Statistics postgraduate (M.Sc., Pondicherry University)
LinkedIn: linkedin.com/in/durga-vara-prasad-ab8b8634b | GitHub: github.com/DurgaVaraPrasad-03
