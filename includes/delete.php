<?php
require_once "../config/database.php";

if (isset($_GET['id'])) {
    $conn = getConnection();
    
    $id = intval($_GET['id']);
    
    // Use prepared statement
    $stmt = $conn->prepare("DELETE FROM users WHERE id = ?");
    $stmt->bind_param("i", $id);
    
    if ($stmt->execute()) {
        header("Location: ../index.php?message=User deleted successfully");
    } else {
        header("Location: ../index.php?error=Error deleting user");
    }
    
    $stmt->close();
    $conn->close();
    exit();
}
?>
