from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware


from database import get_connection

app = FastAPI(title = "Geoinfra Project Progress API")

#react frontend communicate with FASTAPI
app.add_middleware(
    CORSMiddleware,
    allow_origins = ["http://localhost:5173","http://127.0.0.1:5173"],
    allow_credentials = True,
    allow_methods = ["*"],
    allow_headers = ["*"],
)

# SQL query for project-wise report
PROJECT_REPORT_QUERY = """ 
WITH progress_by_pipeline AS (
    SELECT
        pipeline_id,
        SUM(length_laid_m) AS completed_length
    FROM Pipeline_Progress
    GROUP BY pipeline_id
),

project_totals AS (
    SELECT
        pr.project_id,
        pr.project_name,
        pr.location,

        COUNT(pl.pipeline_id) AS number_of_pipelines,

        COALESCE(SUM(pl.planned_length_m), 0) AS planned_length,

        COALESCE(
            SUM(COALESCE(pp.completed_length, 0)), 0
        ) AS completed_length

    FROM projects pr

    LEFT JOIN pipeline pl
        ON pr.project_id = pl.project_id

    LEFT JOIN progress_by_pipeline pp
        ON pl.pipeline_id = pp.pipeline_id

    GROUP BY
        pr.project_id,
        pr.project_name,
        pr.location
)

SELECT
    project_name,
    location,
    number_of_pipelines,
    planned_length,
    completed_length,

    planned_length - completed_length AS pending_length,

    ROUND(
        completed_length * 100.0 /
        NULLIF(planned_length, 0),
        2
    ) AS progress_percentage

FROM project_totals 
"""

# helper function to execute SQL
def execute_report_query(query):
    try:
        with get_connection() as conn:
            with conn.cursor() as cur:
                cur.execute(query)
                return cur.fetchall()

    except Exception as e:
        print("Database error:",e)
        raise HTTPException(
            status_code = 500,
            detail = "Unable to fetch report from database" 
        )


# API 1: Project-wise progress report Q-5 query
@app.get("/api/reports/project-progress")
def get_project_progress():
    query = PROJECT_REPORT_QUERY + """
    order by progress_percentage ASC NULLS LAST;
    """
    return execute_report_query(query)


# API 2: Projects below 50% progress (Q4)
@app.get("/api/reports/below-50")
def get_projects_below_50():

    query = f"""
    SELECT *
    FROM (
        {PROJECT_REPORT_QUERY}
    ) AS report

    WHERE progress_percentage < 50

    ORDER BY progress_percentage ASC NULLS LAST;
    """

    return execute_report_query(query)


# TEST API
@app.get("/")
def home():
    return {"message": "GEOINFRA API is running"}
    