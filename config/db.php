<?php
$host = '127.0.0.1';
$user = 'root';
$password = '';
$db_name = 'sistem_pengaduan';

$conn = new mysqli($host, $user, $password, $db_name);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
