<?php

include "connect.php";

$id=filterRequest("id");


$projects = getallData("mprojectsview","manager = $id");