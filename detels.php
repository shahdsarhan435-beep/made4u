<?php
require_once 'config.php';
// $pdo is available from config.php

$product_id = $_GET['id'] ?? null;
if (!$product_id) {
    die('No product selected.');
}

$stmt = $pdo->prepare("SELECT * FROM product WHERE id = ?");
$stmt->execute([$product_id]);
$product = $stmt->fetch();

if (!$product) {
    // Try to fetch from 'products' table if not found in 'product' (since index page uses 'products')
    // The schema says: 'products' (id, name, price, image, category) 
    // and 'product' (id, name, price, description, sizes, image)
    // index page links to details.php?id=...
    // The user has TWO tables for products? 
    // If I click a product from index (table: products), I go here.
    // If table 'product' (singular) doesn't have it, I should check 'products'.
    // But 'products' table doesn't have description/sizes.
    // I will assume the user has data in 'product' table or I should use 'products' table as fallback.
    // Let's stick to 'product' table for now as per original code.
    // If 'product' table is empty, this page will fail.
    // I'll add a check.
    
    // Fallback query to 'products' just in case
    $stmt2 = $pdo->prepare("SELECT * FROM products WHERE id = ?");
    $stmt2->execute([$product_id]);
    $product2 = $stmt2->fetch();
    
    if ($product2) {
        $product = $product2;
        // Add default description/sizes if missing
        $product['description'] = $product['description'] ?? 'No description available.';
        $product['sizes'] = $product['sizes'] ?? 'S,M,L,XL';
    } else {
        die('Product not found in database.');
    }
}

$sizes = [];
if (!empty($product['sizes'])) {
    $sizes = explode(',', $product['sizes']); 
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Made4U - <?= htmlspecialchars($product['name']) ?></title>
    <link rel="stylesheet" href="index.css">
    <link rel="stylesheet" href="index2.css">
    <link rel="stylesheet" href="detels.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    
    <?php include 'header.php'; ?>

    <section class="section-one" id="detailsContainer">  
        
    


        <div class="content">
            <div class="product-img">
                <img src="<?= htmlspecialchars($product['image']) ?>" id="productImage" alt="<?= htmlspecialchars($product['name']) ?>">
            </div>
            <div class="text">
                <div class="details">
                    <h1 class="product-name" id="productTitle"><?= htmlspecialchars($product['name']) ?></h1>
                    <p class="price" id="productPrice"><?= htmlspecialchars($product['price']) ?> EGP</p>
                    <p class="description-text" id="productDescription"><?= htmlspecialchars($product['description'] ?? 'No description.') ?></p>
                </div>
                
                <div class="sizes">
                    <?php if (!empty($sizes)): ?>
                        <?php foreach($sizes as $index => $size): ?>
                            <?php $s = trim($size); if(!$s) continue; ?>
                            <input type="radio" id="size-<?= $index ?>" name="productSize" value="<?= htmlspecialchars($s) ?>" <?= $index===0?'checked':'' ?>>
                            <label for="size-<?= $index ?>"><?= htmlspecialchars($s) ?></label>
                        <?php endforeach; ?>
                    <?php else: ?>
                        <p>No sizes available</p>
                    <?php endif; ?>
                </div>
                
                <div class="bey-details">
                    <div class="quantity-counter">
                        <button id="decrement-btn" class="counter-btn minus-btn">-</button>
                        <span id="quantity-display">1</span>
                        <button id="increment-btn" class="counter-btn plus-btn">+</button>
                    </div>
                    <button id="add-to-cart-details-btn" class="add-to-cart cart-button"
                            data-id="<?= $product['id'] ?>" 
                            data-name="<?= htmlspecialchars($product['name']) ?>" 
                            data-price="<?= htmlspecialchars($product['price']) ?>" 
                            data-image="<?= htmlspecialchars($product['image']) ?>" 
                            data-size="<?= htmlspecialchars($sizes[0] ?? '') ?>" 
                            data-qty="1">
                        Add To Cart
                    </button>
                    <a href="cart.php" class="bey-button" id="buy-it-now-btn">Buy Now</a>
   </div>

                      <div class="seller-box">
 
    <h3>Seller Info</h3>
    
    <p>Name: <span id="seller-name"><?= htmlspecialchars($product['seller_name'] ?? 'Not Specified') ?></span></p>
    <p>Phone: <span id="seller-phone"><?= htmlspecialchars($product['seller_phone'] ?? 'Not Available') ?></span></p>
</div>
      
                </div>
            </div>
        </div>

    </section>
    
    <?php include 'footer.php'; ?>

    <script>
    document.addEventListener('DOMContentLoaded', function() {
        const qtyDisplay = document.getElementById('quantity-display');
        const incBtn = document.getElementById('increment-btn');
        const decBtn = document.getElementById('decrement-btn');
        const addBtn = document.getElementById('add-to-cart-details-btn');
        const buyBtn = document.getElementById('buy-it-now-btn');
        
        // Update quantity
        let q = 1;
        if (incBtn && decBtn && qtyDisplay && addBtn) {
            incBtn.onclick = function() {
                q++;
                qtyDisplay.textContent = q;
                addBtn.dataset.qty = q;
            };
            decBtn.onclick = function() {
                if (q > 1) {
                    q--;
                    qtyDisplay.textContent = q;
                    addBtn.dataset.qty = q;
                }
            };
        }

        // Handle Size Selection
        const radios = document.querySelectorAll('input[name="productSize"]');
        function getSelectedSize() {
            const checked = document.querySelector('input[name="productSize"]:checked');
            return checked ? checked.value : (radios.length > 0 ? radios[0].value : '');
        }

        // Initialize button data
        if(addBtn) {
             addBtn.dataset.size = getSelectedSize();
        }

        radios.forEach(r => {
            r.addEventListener('change', function() {
                if(addBtn) addBtn.dataset.size = this.value;
            });
        });

        // Buy Now Logic - Behaves like Add to Cart + Checkout
        if(buyBtn) {
            buyBtn.addEventListener('click', function(e) {
                e.preventDefault();
                
                // Construct item object compatible with main.js addToCart
                const product = {
                    id: addBtn.dataset.id,
                    name: addBtn.dataset.name,
                    price: parseFloat(addBtn.dataset.price),
                    image: addBtn.dataset.image,
                    quantity: q,
                    size: getSelectedSize()
                };
                
                // Use global addToCart from main.js
                if(typeof addToCart === 'function') {
                    addToCart(product);
                    window.location.href = 'cart.php';
                } else {
                    alert('System error: Cart function not loaded.');
                }
            });
        }
    });
    </script>
</body>
</html>