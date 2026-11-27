<?php
// =====================================================================
// DATABASE CONNECTION (MySQL - cortis_db)
// =====================================================================

$host     = "localhost";
$username = "root";
$password = "";          // Default XAMPP password is empty
$database = "cortis_db";

$conn = new mysqli($host, $username, $password, $database);

// Set UTF-8 charset
$conn->set_charset("utf8mb4");

// Check connection
if ($conn->connect_error) {
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "Database connection failed: " . $conn->connect_error
    ]);
    exit();
}
?>
