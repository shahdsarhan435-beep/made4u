<?php
// Fix: Ensure config is loaded or connection is made
require_once 'config.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $product_name   = mysqli_real_escape_string($conn, $_POST['product_name']);
    $price          = mysqli_real_escape_string($conn, $_POST['price']);
    $category       = mysqli_real_escape_string($conn, $_POST['category']);
    $sizes          = isset($_POST['sizes']) ? implode(",", $_POST['sizes']) : "";
    $designer_name  = mysqli_real_escape_string($conn, $_POST['designer_name']);
    $designer_email = mysqli_real_escape_string($conn, $_POST['designer_email']);
    $designer_phone = mysqli_real_escape_string($conn, $_POST['designer_phone']);

    // تجهيز رفع الصورة
    $image = time() . "_" . basename($_FILES['product_image']['name']);
    $uploadDir = "uploads/";

    // إنشاء المجلد لو مش موجود
    if (!is_dir($uploadDir)) {
        mkdir($uploadDir, 0777, true);
    }

    $uploadPath = $uploadDir . $image;

    // رفع الصورة والتحقق
    if (move_uploaded_file($_FILES['product_image']['tmp_name'], $uploadPath)) {

        // Use the relative path for the database so it displays correctly
        $dbImage = $uploadDir . $image;

        $sql = "INSERT INTO designers
        (product_name, price, sizes, image, designer_name, designer_email, designer_phone, category, status)
        VALUES
        ('$product_name', '$price', '$sizes', '$dbImage', '$designer_name', '$designer_email', '$designer_phone', '$category', 'Pending')";

        if (mysqli_query($conn, $sql)) {
            echo "<script>
                document.addEventListener('DOMContentLoaded', function(){
                    document.getElementById('successMessage').style.display = 'block';
                });
            </script>";
        } else {
            echo "<script>alert('خطأ في قاعدة البيانات: " . mysqli_error($conn) . "');</script>";
        }

    } else {
        echo "<script>alert('حدث خطأ أثناء رفع الصورة. تحقق من مجلد uploads وصلاحياته.');</script>";
    }
}
?>

<!doctype html>
<html lang="en" dir="ltr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="designer.css">
  <title>Made4U - Designers space</title>
  <style>
    /* Inline fix for select box to match input style */
    select {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 5px;
      background: white;
    }
  </style>
</head>
<body>

<div class="container">
  <h2>Designers space</h2>

  <form id="designerUploadForm" method="POST" enctype="multipart/form-data">

    <div class="success-message" id="successMessage" style="display:none;">
      تم الإرسال، انتظر الرد من فريق الدعم ✔  
    </div>

    <label>Product name</label>
    <input type="text" name="product_name" required>

    <label>Category</label>
    <select name="category" required>
        <option value="men">Men</option>
        <option value="women">Women</option>
    </select>

    <label>Price</label>
    <input type="number" name="price" required>

    <label>Available sizes</label>
    <div class="sizes-container">
      <input type="checkbox" id="sizeS" name="sizes[]" value="S">
      <label for="sizeS" class="size-btn">S</label>

      <input type="checkbox" id="sizeM" name="sizes[]" value="M">
      <label for="sizeM" class="size-btn">M</label>

      <input type="checkbox" id="sizeL" name="sizes[]" value="L">
      <label for="sizeL" class="size-btn">L</label>

      <input type="checkbox" id="sizeXL" name="sizes[]" value="XL">
      <label for="sizeXL" class="size-btn">XL</label>

      <input type="checkbox" id="sizeXXL" name="sizes[]" value="XXL">
      <label for="sizeXXL" class="size-btn">XXL</label>
    </div>

    <label>Product photo</label>
    <div class="upload-area" id="uploadArea">
         <p>Drag the image here or tap to select</p>
    </div>
    <input type="file" id="file-input" name="product_image" accept="image/*" required hidden>

    <hr>

    <hr style="margin:20px 0; opacity:0.3;">

    <h3 style="margin-bottom: 30px;">Designer data</h3>

    <label>Designer name</label>
    <input type="text" name="designer_name" required>

    <label>Email</label>
    <input type="email" name="designer_email" required>

    <label>Phone number</label>
    <input type="text" name="designer_phone" required>

    <button class="submit-btn" type="submit">Send design</button>

  </form>
</div>

<script>
  const uploadArea = document.getElementById("uploadArea");
  const fileInput = document.getElementById("file-input");

  // Click to choose file
  uploadArea.addEventListener("click", () => {
    fileInput.click();
  });

  // When file selected
  fileInput.addEventListener("change", () => {
    uploadArea.innerHTML = "<p>✔ تم اختيار الصورة</p>";
  });

  // Drag & Drop
  uploadArea.addEventListener("dragover", (e) => {
    e.preventDefault();
    uploadArea.classList.add("dragover");
  });

  uploadArea.addEventListener("dragleave", () => {
    uploadArea.classList.remove("dragover");
  });

  uploadArea.addEventListener("drop", (e) => {
    e.preventDefault();
    uploadArea.classList.remove("dragover");

    fileInput.files = e.dataTransfer.files;
    uploadArea.innerHTML = "<p>✔ تم رفع الصورة</p>";
  });

  // REMOVED the conflicting 'submit' event listener that was using fetch()
  // Now it relies on the standard browser form submission to the PHP script above.
</script>

</body>
</html>