<?php

include "connect.php";

$id=filterRequest("id");


$projects = getallData("projectsview","tasks_assigned_to = $id");