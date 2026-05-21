<?php

include"../connect.php";

$email = filterRequest("email");
$newpassword = filterRequest("password");  // Get the actual new password

// Hash the new password
$password = sha1($_POST["password"]);

$data = array("users_password"=>$password);
updateData("users",$data,"users_email= '$email'");