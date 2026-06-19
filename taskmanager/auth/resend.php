<?php

include("../connect.php");

$email = filterRequest("email");
$verifiycode = rand(10000, 99999);

$data=array("users_verifiycode" => $verifiycode);
updateData("users", $data, "users_email = '$email'");

SendEmail("Verification Code  Task Manager App", "Your verification code is: " . $verifiycode, $email);
