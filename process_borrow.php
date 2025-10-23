<?php
include 'db_connection.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $student_id = $_POST['student_id'];
    $fullname = $_POST['fullname'];
    $book_id = $_POST['book_id'];
    $book_title = $_POST['book_title'];

    // Insert into borrow_history
    $sql = "INSERT INTO borrow_history (student_id, fullname, book_id, book_title)
            VALUES (?, ?, ?, ?)";

    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ssis", $student_id, $fullname, $book_id, $book_title);

    if ($stmt->execute()) {
        header("Location: index.php?success=1"); // Go back to main page
        exit();
    } else {
        echo "Error: " . $stmt->error;
    }

    $stmt->close();
}
$conn->close();
?>
