<?php
include "condb.php";
header("Content-Type: application/json");

try {

    $eq_name = $_POST['eq_name'];
    $num = $_POST['num'];
    $detail = $_POST['detail'];

    $imageName = "";

    if (isset($_FILES['image'])) {
        $targetDir = "images/";
        $imageName = time() . "_" . basename($_FILES["image"]["name"]);
        move_uploaded_file($_FILES["image"]["tmp_name"], $targetDir . $imageName);
    }

    $sql = "INSERT INTO equipment (eq_name, detail, num, image)
            VALUES (:eq_name, :detail, :num, :image)";

    $stmt = $conn->prepare($sql);
    $stmt->bindParam(":eq_name", $eq_name);
    $stmt->bindParam(":detail", $detail);
    $stmt->bindParam(":num", $num);
    $stmt->bindParam(":image", $imageName);

    $stmt->execute();

    echo json_encode(["success" => true]);

} catch (PDOException $e) {
    echo json_encode(["success" => false, "error" => $e->getMessage()]);
}
?>