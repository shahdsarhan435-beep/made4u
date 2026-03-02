<?php
$conn = mysqli_connect("localhost", "root", "Alahly12345&", "my_project");
if(!$conn){
    die(json_encode(['error' => 'Database connection failed: ' . mysqli_connect_error()]));
}
mysqli_set_charset($conn, "utf8mb4");
header('Content-Type: application/json');
?>