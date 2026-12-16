/*query 1 - sum of length_laid_m accoding to project id's */
SELECT pr.project_id,pr.project_name,
SUM(pp.length_laid_m) AS completed_length_m
FROM Projects pr
JOIN Pipeline p
ON pr.project_id = p.project_id
JOIN Pipeline_Progress pp
ON p.pipeline_id = pp.pipeline_id
GROUP BY pr.project_id,pr.project_name
ORDER BY project_id

/*Q2 Pipeline-wise pending length */
SELECT
pl.pipeline_id,pl.pipeline_name,
pl.planned_length_m AS planned_length,
COALESCE(SUM(pp.length_laid_m), 0) AS completed_length,

pl.planned_length_m - COALESCE(SUM(pp.length_laid_m), 0) AS pending_length
FROM pipeline pl
LEFT JOIN pipeline_progress pp ON pl.pipeline_id = pp.pipeline_id
GROUP BY pl.pipeline_id,pl.planned_length_m
ORDER BY pl.pipeline_id;


/* Q3 -project wise pending length */
-- SELECT pr.project_id, pr.project_name,
-- sum(pl.planned_length_m) AS planned_length,
-- COALESCE(SUM(pp.length_laid_m),0) AS completed_length,
-- SUM(pl.planned_length_m) - COALESCE(sum(pp.length_laid_m)) AS pending_length
-- FROM Projects pr

-- LEFT JOIN Pipeline pl
-- ON pr.project_id = pl.project_id

-- LEFT JOIN Pipeline_Progress pp
-- ON  pl.pipeline_id = pp.pipeline_id
-- GROUP BY pr.project_id,pr.project_name
-- ORDER BY pr.project_id


SELECT
pr.project_id, pr.project_name,
SUM(pl.planned_length_m) AS planned_length,
SUM(COALESCE(pp.completed_length, 0)) AS completed_length,

SUM(pl.planned_length_m) - SUM(COALESCE(pp.completed_length, 0)) AS pending_length
FROM Projects pr
LEFT JOIN Pipeline pl
ON pr.project_id = pl.project_id
LEFT JOIN (
	SELECT pipeline_id,
    SUM(length_laid_m) AS completed_length
    FROM Pipeline_Progress 
    GROUP BY pipeline_id
)pp
    ON pl.pipeline_id = pp.pipeline_id

GROUP BY
    pr.project_id,
    pr.project_name
ORDER BY pr.project_id;


/*Q-4 project progress in percentage below 50% */
SELECT pr.project_id,pr.project_name,
SUM(pl.planned_length_m) AS planned_length,
SUM(COALESCE(pp.completed_length, 0)) AS completed_length,
(
   SUM(COALESCE(pp.completed_length, 0)) * 100.0 / NULLIF(SUM(pl.planned_length_m), 0)
) AS progress_percentage
FROM Projects pr

LEFT JOIN Pipeline pl
ON pr.project_id = pl.project_id

LEFT JOIN 
(
    SELECT pipeline_id,
    SUM(length_laid_m) AS completed_length
    FROM Pipeline_Progress
    GROUP BY pipeline_id
) pp
ON pl.pipeline_id = pp.pipeline_id
GROUP BY
    pr.project_id,
    pr.project_name
HAVING
    SUM(COALESCE(pp.completed_length, 0)) * 100.0
    / NULLIF(SUM(pl.planned_length_m), 0) < 50

ORDER BY pr.project_id;


/* Q5 Project-wise progress report */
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

ORDER BY progress_percentage ASC NULLS LAST;
