<?php

include "../connect.php";

$id=filterRequest("id");

$projectid = filterRequest("projectid");

getAllData("tasks", "tasks_assigned_to = ? AND tasks_project = ? AND tasks_status = 2", array($id, $projectid));