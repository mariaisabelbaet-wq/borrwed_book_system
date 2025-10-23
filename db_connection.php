


<?php
$servername = "localhost";
$username   = "root";       // your MySQL username
$password   = "";           // your MySQL password (empty if none)
$dbname     = "borrowing_book"; // <-- change this to your database name

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
  die("Connection failed: " . $conn->connect_error);
}
?>
