<?php

include "connect.php";

$id = filterRequest("id");
$projectid = filterRequest("projectid");

$projects = getallData("homepageview", "tasks_assigned_to = ? AND projects_id = ?", array($id, $projectid));