<?php
header('Content-Type: application/json');
require_once 'config.php';

// $conn is available from config.php

$sql = "SELECT * FROM products";
$result = mysqli_query($conn, $sql);

$products = [];
while ($row = mysqli_fetch_assoc($result)) {
    // Convert numeric strings to numbers if needed, though JSON handles strings fine usually.
    // Ensure image path is correct.
    $products[] = $row;
}

echo json_encode($products);
?>