<?php

include("../connect.php");

$email = filterRequest("email");
$verifiycode = filterRequest("verifiycode");

$stmt = $con->prepare(" SELECT * FROM users 
WHERE users_email = ? 
AND users_verifiycode = ? ");

$stmt->execute(array($email, $verifiycode));

$count = $stmt->rowCount();

result($count);