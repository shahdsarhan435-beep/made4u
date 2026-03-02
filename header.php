<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
$is_logged_in = isset($_SESSION['user_id']);
$user_name = $_SESSION['user_name'] ?? 'User';
?>
<!-- Header -->
<header>
    <div class="logo">
        <a href="index.php"><img src="logo.png" alt="Made4U Logo"></a>
    </div>
    <nav class="desktop-nav">
        <a href="index.php#collections" class="collections">Collections</a>
        <a href="designer.php">Designers</a>
        <a href="index.php#services" class="about-us">Services</a>
        <a href="contact.php" class="about-us">Contact Us</a>
    </nav>
    <div class="icons desktop-icons">
        <a href="cart.php" class="wishlist">Cart</a>
        <?php if ($is_logged_in): ?>
            <span style="margin-left:15px; font-weight:bold; color:#251a1e;"><?= htmlspecialchars($user_name) ?></span>
            <a href="auth.php?logout=true">Logout</a>
        <?php else: ?>
            <a onclick="openModal('login')">Login</a>
            <a onclick="openModal('signup')">Sign Up</a>
        <?php endif; ?>
    </div>
    <i class="fa-solid fa-bars menu-toggle"></i>
</header>

<!-- Sidebar -->
<div class="sidebar">
    <i class="fa-solid fa-xmark sidebar-close"></i>
    <h3 class="sidebar-title">Menu</h3>
    <div class="sidebar-nav">
        <a href="index.php#collections" class="collections">Collections</a>
        <a href="designer.php">Designers</a>
        <a href="index.php#services" class="about-us">Services</a>
        <a href="contact.php" class="about-us">Contact Us</a>
    </div>
    <h3 class="sidebar-title">Account</h3>
    <div class="sidebar-icons">
        <a href="cart.php">Cart</a>
        <?php if ($is_logged_in): ?>
            <a><i class="fa-solid fa-user"></i> <?= htmlspecialchars($user_name) ?></a>
            <a href="auth.php?logout=true"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        <?php else: ?>
            <a onclick="openModal('login')"><i class="fa-solid fa-user"></i> Login</a>
            <a onclick="openModal('signup')"><i class="fa-solid fa-user-plus"></i> Sign Up</a>
        <?php endif; ?>
    </div>
</div>

<!-- Auth Modal -->
<div class="modal" id="authModal">
    <div class="modal-content">
        <span class="close" onclick="closeModal()">&times;</span>

        <form id="loginForm" class="active" action="auth.php" method="POST">
            <h2>Login</h2>
            <div class="inputForm"><input type="text" name="emaile" placeholder="Email" class="input" required></div>
            <div class="inputForm"><input type="password" name="psaaword" placeholder="Password" class="input" required></div>
            <button class="button-submit" type="submit" name="login">Login</button>
            <p class="p">Don't have an account? <span class="link-btn" onclick="showSignup()">Sign Up</span></p>
        </form>

        <form id="signupForm" action="auth.php" method="POST">
            <h2>Sign Up</h2>
            <div class="inputForm"><input type="text" name="userName" placeholder="User Name" class="input" required></div>
            <div class="inputForm"><input type="text" name="emaile" placeholder="Email" class="input" required></div>
            <div class="inputForm"><input type="password" name="psaaword" placeholder="Password" class="input" required></div>
            <button class="button-submit" type="submit" name="signup">Sign Up</button>
            <p class="p">Already have an account? <span class="link-btn" onclick="showLogin()">Login</span></p>
        </form>
    </div>
</div>