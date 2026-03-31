<?php
include 'condb.php';
header('Content-Type: application/json');

try {

    $id = $_POST['id'];
    $eq_name = $_POST['eq_name'];
    $num = $_POST['num'];
    $detail = $_POST['detail'];
    $oldImage = $_POST['old_image'];

    $imageName = $oldImage;

    if (isset($_FILES['image'])) {

        $targetDir = "images/";
        $imageName = time() . "_" . basename($_FILES["image"]["name"]);
        move_uploaded_file($_FILES["image"]["tmp_name"], $targetDir . $imageName);

        if ($oldImage != "" && file_exists($targetDir . $oldImage)) {
            unlink($targetDir . $oldImage);
        }
    }

    $sql = "UPDATE equipment 
            SET eq_name = :eq_name,
                num = :num,
                detail = :detail,
                image = :image
            WHERE id = :id";

    $stmt = $conn->prepare($sql);

    $stmt->bindParam(':id', $id);
    $stmt->bindParam(':eq_name', $eq_name);
    $stmt->bindParam(':num', $num);
    $stmt->bindParam(':detail', $detail);
    $stmt->bindParam(':image', $imageName);

    $stmt->execute();

    echo json_encode(["success" => true]);

} catch (PDOException $e) {

    echo json_encode([
        "success" => false,
        "error" => $e->getMessage()
    ]);
}
?>