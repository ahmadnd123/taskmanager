<?php

include("../connect.php");

$email = filterRequest("email");
$verifiycode = filterRequest("verifiycode");

$stmt = $con->prepare(" SELECT * FROM users 
WHERE users_email = ? 
AND users_verifiycode = ? ");

$stmt->execute(array($email, $verifiycode));

$count = $stmt->rowCount();

if ($count > 0) {
    $data = array("users_approve" => 1);
    updateData("users", $data, "users_email = '$email'");
}
else{
    printFailed("Verification code is not correct");
}