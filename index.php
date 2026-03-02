<?php
require_once 'config.php';

$login_error = "";
$signup_error = "";
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Made4U</title>
    <link rel="stylesheet" href="index.css">
    <link rel="stylesheet" href="index2.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>

<body>

    <section class="index-page">
        <?php include 'header.php'; ?>

        <div class="caption">
            <div class="search-container">
                <form action="search.HTML" method="GET" class="search-bar">
                    <input type="text" name="query" placeholder="Search About Product" required>
                    <button type="submit">Search</button>
                </form>
                <div class="glow"></div>
            </div>
            <div class="par">The trusted platform connecting customers and top factories.</div>
        </div>
    </section>

    <!-- Collections Section -->
    <section class="second-section" id="collections">
        <div class="second-section-title">
            <p class="p-title">Collections</p>
        </div>
        <div class="filter-buttons">
            <button class="filter-btn active" data-filter="all">All</button>
            <button class="filter-btn" data-filter="men">Men</button>
            <button class="filter-btn" data-filter="women">Women</button>
        </div>
        <div class="cards-frame">
            <?php
            $sql_products = "SELECT * FROM products ORDER BY id DESC";

            $result_products = mysqli_query($conn, $sql_products);
            if ($result_products && mysqli_num_rows($result_products) > 0) {
                while ($row = mysqli_fetch_assoc($result_products)) {
                    $category = isset($row['category']) ? $row['category'] : 'men';
            ?>
                    <div class="card" data-category="<?php echo htmlspecialchars($category); ?>">
                        <div class="card__content">
                            <img class="a" src="<?php echo htmlspecialchars($row['image']); ?>" alt="<?php echo htmlspecialchars($row['name']); ?>">
                            <h3 class="product-name"><?php echo htmlspecialchars($row['name']); ?></h3>
                            <div class="info">
                                <span class="price"><?php echo htmlspecialchars($row['price']); ?> EGP</span>
                                <button class="add-to-cart"
                                    data-id="<?php echo $row['id']; ?>"
                                    data-name="<?php echo htmlspecialchars($row['name']); ?>"
                                    data-price="<?php echo htmlspecialchars($row['price']); ?>"
                                    data-image="<?php echo htmlspecialchars($row['image']); ?>"
                                    data-sizes="<?php echo htmlspecialchars($row['sizes'] ?? ''); ?>"
                                    title="Add to Cart">
                                    <i class="fa-solid fa-cart-shopping cart-icon"></i>
                                </button>
                            </div>
                            <a href="detels.php?id=<?php echo $row['id']; ?>" class="btn-seller">Details</a>
                        </div>
                    </div>
            <?php
                }
            } else {
                echo "<p style='text-align:center;width:100%;'>No products found.</p>";
            }
            ?>
        </div>
        <!-- Pagination Container (Filled by JS) -->
        <div class="pagination-buttons"></div>
    </section>

    <div class="section-divider"></div>


    <section class="services" id="services">
        <h2 class="section-title">Services We Offer</h2>

        <div class="services-container">

            <!-- Card 1 -->
            <div class="service-card">
                <img src="custom-tailoring.jpg" alt="Custom Tailoring">
                <h3>Custom made upon request</h3>
                <p>We execute any design to precise measurements and with the best materials to ensure the perfect shape.</p>
            </div>

            <!-- Card 2 -->
            <div class="service-card">
                <img src="dress-making.jpg" alt="Dress Making">
                <h3>Tailor made dresses</h3>
                <p>Tailoring evening and casual dresses with excellent materials and professional embroidery to suit all occasions.</p>
            </div>

            <!-- Card 3 -->
            <div class="service-card">
                <img src="designer-marketing.jpg" alt="Alterations">
                <h3>Marketing Designers Products</h3>
                <p>Any designer can upload their products to the
                    "<a href="designer.php">Designers Space</a>"
                    page and present them to us for marketing on our website.</p>
            </div>

        </div>
    </section>

    <div class="section-divider"></div>

    <section class="why-choose">
        <div class="why-content">

            <h2>Why Choose Our Services?</h2>

            <ul class="why-list">
                <li>
                    <span class="icon">✔</span>
                    High-quality tailoring and excellent materials
                </li>
                <li>
                    <span class="icon">✔</span>
                    Precise measurements and meticulous attention to detail
                </li>
                <li>
                    <span class="icon">✔</span>
                    Custom designs according to customer request
                </li>
                <li>
                    <span class="icon">✔</span>
                    Fast execution while maintaining quality
                </li>
            </ul>

        </div>

        <div class="why-image">
            <img src="tailoring-quality.png" alt="Tailoring Service">
        </div>
    </section>

    <div class="section-divider"></div>

    <?php include 'footer.php'; ?>
  
</body>

</html>