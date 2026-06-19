CREATE VIEW  projectsview AS
SELECT distinct projects.*, tasks.tasks_assigned_to FROM projects
INNER JOIN tasks on projects.projects_id=tasks.tasks_project

CREATE VIEW homepageview AS
SELECT 
    projects.projects_id,
    projects.projects_name,
    projects.projects_end,
    tasks.tasks_assigned_to,
    COUNT(*) AS all_tasks,
    SUM(CASE WHEN tasks.tasks_status = 3 THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN tasks.tasks_status = 2 THEN 1 ELSE 0 END) AS inprogress,
    SUM(CASE WHEN tasks.tasks_status = 1 THEN 1 ELSE 0 END) AS notstarted,
    

    ROUND(
        (
            SUM(
                CASE 
                    WHEN tasks.tasks_status = 3 THEN
                        CASE 
                            WHEN tasks.tasks_priority = 4 THEN 1
                            WHEN tasks.tasks_priority = 5 THEN 2
                            WHEN tasks.tasks_priority = 6 THEN 3
                            ELSE 1
                        END
                    ELSE 0
                END
            ) / 
            NULLIF(
                SUM(
                    CASE 
                        WHEN tasks.tasks_priority = 4 THEN 1
                        WHEN tasks.tasks_priority = 5 THEN 2
                        WHEN tasks.tasks_priority = 6 THEN 3
                        ELSE 1
                    END
                ), 0
            )
        ) * 100, 1
    ) AS completedpercentage

FROM projects
INNER JOIN tasks ON projects.projects_id = tasks.tasks_project
GROUP BY projects.projects_id;




create view mprojectsview as
Select distinct t.teams_manager as manager ,
 p.projects_id,
 p.projects_end,
 p.projects_start,
 p.projects_name,
 p.projects_name_ar,
 p.projects_desc,
 p.projects_desc_ar 
 from teams t
INNER Join teammembers te on te.teammembers_team = t.teams_id
INNER Join projectsview p on te.teammembers_employee = p.tasks_assigned_to

select t.*,te.* from teams t
INNER JOIN teamembers te on te.teammembers_team = t.teams_id

select mp.* t.* ,
count(select tasks_assigned_to from tasks Where tasks_assigned_to = 8) as managertasks,
count(
select t.tasks_assigned_to, te.* from teams te
INNER JOIN teammembers tm on te.teams_id = tm.teammebers_team
INNEr Join tasks t on t.tasks_assigned_to = tm.teammembers_employee
Where te.manager = 8) as teamtasks
from mprojectsview mp
INNER JOIN teams t on mp.manager = t.teams_manager


count(select tasks_assigned_to from tasks Where tasks_assigned_to = 8) as managertasks,
count(
select t.tasks_assigned_to, te.* from teams te
INNER JOIN teammembers tm on te.teams_id = tm.teammebers_team
INNEr Join tasks t on t.tasks_assigned_to = tm.teammembers_employee
Where te.manager = 8) as teamtasks,



select t.tasks_assigned_to, te.* from teams te
INNER JOIN teammembers tm on te.teams_id = tm.teammembers_team
INNEr Join tasks t on t.tasks_assigned_to = tm.teammembers_employee

select Count(*),te.teams_name from teams te
INNER JOIN teammembers tm on te.teams_id = tm.teammembers_team
INNEr Join tasks t on t.tasks_assigned_to = tm.teammembers_employee
Where te.teams_manager = 3 And t.tasks_project = 2 
Group by te.teams_name

select t.* from teams te
INNER JOIN teammembers tm on te.teams_id = tm.teammembers_team
INNEr Join tasks t on t.tasks_assigned_to = tm.teammembers_employee
Where te.teams_manager = 8
Group by te.teams_name

select mp.*, t.* ,
    (SELECT COUNT(*) FROM tasks WHERE tasks_assigned_to = 3) AS managertasks,
    (
select Count(*) from teams te
INNER JOIN teammembers tm on te.teams_id = tm.teammembers_team
INNEr Join tasks t on t.tasks_assigned_to = tm.teammembers_employee
INNEr Join teams on teams.teams_id = te.teams_id
Where te.teams_manager = 3 And t.tasks_project = mp.projects_id
And te.teams_id = teams.teams_id) AS teamtasks
from mprojectsview mp
INNER JOIN teams t on mp.manager = t.teams_manager
Where mp.manager = 3 and mp.projects_id =1

SELECT 
    mp.*,
    t.*,
    (SELECT COUNT(*) FROM tasks WHERE tasks_assigned_to = 8) AS managertasks,
    (SELECT COUNT(*) 
     FROM teams te
     INNER JOIN teammembers tm ON te.teams_id = tm.teammembers_team
     INNER JOIN tasks t2 ON t2.tasks_assigned_to = tm.teammembers_employee
     WHERE te.teams_manager = 8) AS teamtasks
FROM mprojectsview mp
INNER JOIN teams t ON mp.manager = t.teams_manager;




select t.*,te.* from teams te
INNER JOIN teammembers tm on te.teams_id = tm.teammembers_team
INNEr Join tasks t on t.tasks_assigned_to = tm.teammembers_employee
Where te.teams_manager = 3 And t.tasks_project = 1 and te.teams_id = 1
Group by te.teams_name


SELECT mp.*, 
       t.teams_id,
       t.teams_name,
       (SELECT COUNT(*)
        FROM teammembers tm
        INNER JOIN tasks tsk 
            ON tsk.tasks_assigned_to = tm.teammembers_employee
        WHERE tm.teammembers_team = t.teams_id
          AND tsk.tasks_project = mp.projects_id
       ) AS team_task_count,
        (   select 
            ROUND(
        (
            SUM(
                CASE 
                    WHEN tsk.tasks_status = 3 THEN
                        CASE 
                            WHEN tsk.tasks_priority = 4 THEN 1
                            WHEN tsk.tasks_priority = 5 THEN 2
                            WHEN tsk.tasks_priority = 6 THEN 3
                            ELSE 1
                        END
                    ELSE 0
                END
            ) / 
            NULLIF(
                SUM(
                    CASE 
                        WHEN tsk.tasks_priority = 4 THEN 1
                        WHEN tsk.tasks_priority = 5 THEN 2
                        WHEN tsk.tasks_priority = 6 THEN 3
                        ELSE 1
                    END
                ), 0
            )
        ) * 100, 1
    ) from tasks tsk Where tsk.tasks_created_by = 8 and tsk.tasks_project = 2
    )AS completedpercentage,

       (SELECT COUNT(*) FROM tasks WHERE tasks_assigned_to = 8) AS managertasks
FROM mprojectsview mp
INNER JOIN teams t ON mp.manager = t.teams_manager
WHERE mp.manager = 8 AND mp.projects_id = 2

