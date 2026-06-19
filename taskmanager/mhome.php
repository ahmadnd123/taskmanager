<?php
include "connect.php";

$managerid=filterRequest("managerid");
$projectid = filterRequest("projectid");


$stmt = $con->prepare("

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
    ) from tasks tsk Where tsk.tasks_created_by = ? and tsk.tasks_project = ?
    )AS completedpercentage,

       (SELECT COUNT(*) FROM tasks WHERE tasks_assigned_to = ?) AS managertasks
FROM mprojectsview mp
INNER JOIN teams t ON mp.manager = t.teams_manager
WHERE mp.manager = ? AND mp.projects_id = ?

");


 $stmt->execute(array($managerid,$projectid,$managerid,$managerid, $projectid));
 $data = $stmt->fetchAll(PDO::FETCH_ASSOC);

$count=$stmt->rowCount();
    if ($count > 0) {
        echo json_encode(array("status" => "success", "data" => $data));
    } else {
        echo json_encode(array("status" => "failure"));
    }