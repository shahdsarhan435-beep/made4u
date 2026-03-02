// ===============================================
// كود الصفحة الرئيسية (index)
// ===============================================
const filterButtons = document.querySelectorAll('.filter-btn');
const paginationContainer = document.querySelector('.pagination-buttons');
const cardsFrame = document.querySelector('.cards-frame');

let currentFilter = 'all'; 
let currentPage = 1;       
let cardsPerPage = 10;     

function calculateCardsPerPage() {
    const width = window.innerWidth;
    if (width >= 1200) return 10;
    else if (width >= 992) return 12;
    else if (width >= 768) return 9;
    else return 8;
}

function createCardHTML(product) {
    const imageSrc = product.image || '../media/default-product.jpg';
    return `
        <div class="card" data-category="${product.category}" data-product-id="${product.id}">
            <div class="card__content">
                <img class="a" src="${imageSrc}" alt="${product.name}">
                <h3 class="product-name">${product.name}</h3>
                <div class="info">
                    <span class="price">${product.price} EGP</span>
                    <button class="add-to-cart" 
                        data-id="${product.id}" 
                        data-name="${product.name}" 
                        data-price="${product.price}" 
                        data-image="${imageSrc}"
                        data-qty="1"
                        title="Add to Cart">
                        <i class="fa-solid fa-cart-shopping cart-icon"></i>
                    </button>
                </div>
                <a href="detels.php?id=${product.id}" class="btn-seller">Details</a>
            </div>
        </div>
    `;
}

async function renderProductCards() {
    if (!cardsFrame) return; 
    cardsFrame.style.minHeight = cardsFrame.offsetHeight + "px";
    cardsFrame.innerHTML = '';

    let allProducts = [];
    try {
        const response = await fetch('get_products.php'); 
        if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
        allProducts = await response.json(); 
    } catch (error) {
        console.error('Failed to fetch products:', error);
        cardsFrame.innerHTML = '<p style="text-align:center;color:red;padding:20px;">Unable to load products.</p>';
        if(paginationContainer) paginationContainer.innerHTML = '';
        return;
    }

    const filteredProducts = allProducts.filter(p => currentFilter === 'all' || p.category === currentFilter);
    const totalPages = Math.ceil(filteredProducts.length / cardsPerPage);

    if (currentPage > totalPages && totalPages > 0) currentPage = totalPages;
    else if (totalPages === 0) currentPage = 1;

    const start = (currentPage - 1) * cardsPerPage;
    const end = start + cardsPerPage;
    const productsToDisplay = filteredProducts.slice(start, end);

    const html = productsToDisplay.map(createCardHTML).join('');
    cardsFrame.innerHTML = html;

    renderPaginationButtons(totalPages);
}

filterButtons.forEach(btn => {
    btn.addEventListener('click', () => {
        filterButtons.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        currentFilter = btn.dataset.filter;
        currentPage = 1;
        renderProductCards();
    });
});

if(cardsFrame) {
    window.addEventListener('resize', () => {
        cardsPerPage = calculateCardsPerPage();
        // renderProductCards(); // Disabled for server-side rendering
    });
    document.addEventListener('DOMContentLoaded', () => {
        cardsPerPage = calculateCardsPerPage();
        // renderProductCards(); // Disabled for server-side rendering
    }); 
}

function renderPaginationButtons(totalPages) {
    if (!paginationContainer) return;
    paginationContainer.innerHTML = ''; 
    if (totalPages <= 1) return;

    const maxDisplayButtons = 7;
    const boundaryPages = 1;
    const neighborhoodPages = 2;

    const addButton = (page, text = page) => {
        const btn = document.createElement('button');
        btn.className = 'page-btn';
        btn.textContent = text;
        if (page === currentPage) btn.classList.add('active');
        if (text === '...') btn.setAttribute('disabled', 'disabled');
        else btn.addEventListener('click', () => { currentPage = page; renderProductCards(); });
        paginationContainer.appendChild(btn);
    };

    if (totalPages <= maxDisplayButtons) {
        for (let i = 1; i <= totalPages; i++) addButton(i);
    } else {
        addButton(1);
        let start = Math.max(boundaryPages + 1, currentPage - neighborhoodPages);
        let end = Math.min(totalPages - boundaryPages, currentPage + neighborhoodPages);

        if (currentPage <= neighborhoodPages + boundaryPages) {
            end = maxDisplayButtons - boundaryPages;
            start = boundaryPages + 1;
        } 
        if (currentPage > totalPages - (neighborhoodPages + boundaryPages)) {
            start = totalPages - (maxDisplayButtons - boundaryPages - 1);
            end = totalPages - boundaryPages;
        }
        if (start > boundaryPages + 1) addButton(start - 1, '...');
        for (let i = start; i <= end; i++) addButton(i);
        if (end < totalPages - boundaryPages) addButton(end + 1, '...');
        if (end < totalPages) addButton(totalPages);
    }
}

// Sidebar Logic
const menuToggle = document.querySelector('.menu-toggle');
const sidebar = document.querySelector('.sidebar');
const sidebarClose = document.querySelector('.sidebar-close');
const sidebarLinks = document.querySelectorAll('.sidebar a');

if (menuToggle && sidebar && sidebarClose) {
    function toggleSidebar(){ sidebar.classList.toggle('open'); }
    menuToggle.addEventListener('click', toggleSidebar);
    sidebarClose.addEventListener('click', toggleSidebar);
    sidebarLinks.forEach(link => link.addEventListener('click', ()=> sidebar.classList.remove('open')));
}

// ===============================================
// CART LOGIC
// ===============================================
const cart_key = 'made4u_cart'; 
const SHIPPING = 50;

function readCart(){ 
    try{
        return JSON.parse(localStorage.getItem(cart_key)) || [];
    }catch(e){
        console.error("Error reading cart", e);
        return [];
    } 
}

function writeCart(cart){ 
    localStorage.setItem(cart_key, JSON.stringify(cart)); 
}

function addToCart(item){
    const cart = readCart();
    // Use 'size' (singular) for consistency
    const idx = cart.findIndex(it => it.id == item.id && it.size == item.size);
    const qtyToAdd = parseInt(item.quantity, 10) || 1;
    
    if(idx !== -1) {
        // Ensure quantity is treated as number
        const currentQty = parseInt(cart[idx].quantity, 10) || 0;
        cart[idx].quantity = currentQty + qtyToAdd;
    } else {
        cart.push({...item, quantity: qtyToAdd});
    }
    writeCart(cart);
}

function formatEGP(n){ 
    return n.toFixed(2) + ' EGP'; 
}

function renderCart(){
    const items = readCart();
    const container = document.getElementById('itemsContainer');
    const summaryEl = document.querySelector('.summary'); // Only in cart page?
    // Note: This function seems to be designed for a 'cart page' that displays items list
    // But we are using 'cart.php' as checkout which uses its own inline script.
    // However, the checkout button logic below redirects to cart.php.
    
    // We will keep this function generic if 'itemsContainer' exists
    if(!container) return;

    container.innerHTML='';
    
    if(items.length === 0){
        const emptyNotice = document.getElementById('emptyNotice'); 
        if(emptyNotice) emptyNotice.style.display='block';
        if(document.getElementById('subtotal')) document.getElementById('subtotal').textContent = formatEGP(0);
        if(document.getElementById('total')) document.getElementById('total').textContent = formatEGP(0 + SHIPPING);
        return;
    }

    const emptyNotice = document.getElementById('emptyNotice'); 
    if(emptyNotice) emptyNotice.style.display='none';
    
    let subtotal = 0;
    
    items.forEach((it,idx)=>{
        const itemPrice = Number(it.price);
        const qty = it.quantity || 1;
        subtotal += qty * itemPrice;
        
        const div = document.createElement('div');
        div.className = 'item';
        div.innerHTML = `
        <div class="left">
            <img src="${it.image}" class="item-img" onerror="this.src='../media/default-product.jpg'"/>
            <div class="info">
              <h3 title="${escapeHtml(it.name)}">${escapeHtml(it.name)}</h3>
              <p class="meta"><span class="size">Size: ${escapeHtml(it.size||'—')}</span></p>
              <div class="meta">
                <div class="qty" data-idx="${idx}">
                  <button class="dec">−</button>
                  <span class="count">${qty}</span>
                  <button class="inc">+</button>
                </div>
                <button class="remove" data-idx="${idx}">Remove</button>
              </div>
            </div>
        </div>
        <div class="price">${formatEGP(itemPrice * qty)}</div>`;
        container.appendChild(div);
    });

    if(document.getElementById('subtotal')) document.getElementById('subtotal').textContent = formatEGP(subtotal);
    if(document.getElementById('shipping')) document.getElementById('shipping').textContent = formatEGP(SHIPPING);
    if(document.getElementById('total')) document.getElementById('total').textContent = formatEGP(subtotal + SHIPPING);

    container.querySelectorAll('.qty').forEach(el=>{
        const idx = parseInt(el.dataset.idx, 10);
        el.querySelector('.inc').addEventListener('click', ()=> changeQty(idx, 1));
        el.querySelector('.dec').addEventListener('click', ()=> changeQty(idx, -1));
    });
    container.querySelectorAll('.remove').forEach(btn=>{
        btn.addEventListener('click', ()=> removeItem(parseInt(btn.dataset.idx, 10)));
    });
}

function changeQty(idx, delta){
    const cart = readCart();
    if(!cart[idx]) return;
    
    const currentQty = cart[idx].quantity || 1;
    cart[idx].quantity = Math.max(1, currentQty + delta);
    
    writeCart(cart);
    renderCart();
    animateFlash();
}

function removeItem(idx){
    const cart = readCart();
    if(!cart[idx]) return;
    
    cart.splice(idx, 1);
    writeCart(cart);
    renderCart();
    animateFlash();
}

function animateFlash(){
    const el = document.querySelector('.summary');
    if(!el) return;
    el.animate([{transform:'scale(1.00)'}, {transform:'scale(1.01)'}, {transform:'scale(1.00)'}], {duration:240});
}

function escapeHtml(text) {
  if (!text) return text;
  return text.replace(/&/g, "&amp;")
             .replace(/</g, "&lt;")
             .replace(/>/g, "&gt;")
             .replace(/"/g, "&quot;")
             .replace(/'/g, "&#039;");
}

// Global Click Listener for Add to Cart
document.addEventListener('click', function(e){
    const btn = e.target.closest('.add-to-cart');
    if(!btn) return;
    e.preventDefault();

    const qty = parseInt(btn.dataset.qty || 1, 10);
    const id = btn.dataset.id || Date.now().toString();
    const name = btn.dataset.name || 'Product';
    const price = parseFloat(btn.dataset.price || '0') || 0;
    const image = btn.dataset.image || '../media/default-product.jpg';
    // Map data-sizes to item.size
    const size = btn.dataset.size || btn.dataset.sizes || '';

    addToCart({id, name, price, image, size, quantity: qty});
    
    window.location.href = 'cart.php'; 
});

const checkoutBtn = document.getElementById('checkoutBtn');
if(checkoutBtn) checkoutBtn.addEventListener('click', ()=>{
    const items = readCart();
    if(items.length === 0){ alert('Cart is empty'); return; }
    window.location.href = 'cart.php';
});

document.addEventListener('DOMContentLoaded', ()=>{
    if(document.getElementById('itemsContainer')) renderCart();
});

// FAQ Logic
const readMoreBtn = document.querySelector('.read-more-btn');
const faqWrapper = document.querySelector('.faq-content-wrapper');
if (readMoreBtn && faqWrapper) {
    readMoreBtn.addEventListener('click', function() {
        faqWrapper.classList.toggle('expanded');
        this.textContent = faqWrapper.classList.contains('expanded') ? 'Read Less' : 'Read More';
    });
}

const yearElement = document.getElementById("year");
if (yearElement) yearElement.textContent = new Date().getFullYear();

// Designer Form Logic
const uploadArea = document.getElementById("uploadArea");
const fileInput = document.getElementById("file-input");
const form = document.getElementById("designerForm");
const successMessage = document.getElementById("successMessage");

if(uploadArea && fileInput && form) {
    uploadArea.addEventListener("click", () => fileInput.click());
    fileInput.addEventListener("change", () => uploadArea.innerHTML = "<p>✔ تم اختيار الصورة</p>");
    uploadArea.addEventListener("dragover", (e) => { e.preventDefault(); uploadArea.classList.add("dragover"); });
    uploadArea.addEventListener("dragleave", () => uploadArea.classList.remove("dragover"));
    uploadArea.addEventListener("drop", (e) => {
        e.preventDefault();
        uploadArea.classList.remove("dragover");
        fileInput.files = e.dataTransfer.files;
        uploadArea.innerHTML = "<p>✔ تم رفع الصورة</p>";
    });

    form.addEventListener("submit", function(e){
        e.preventDefault();
        const formData = new FormData(form);
        fetch("/api/designer_submit.php", { method: "POST", body: formData })
        .then(res => {
            if(successMessage) successMessage.style.display = "block";
            setTimeout(() => { window.location.href = "index.php"; }, 2500);
        })
        .catch(err => { alert("Error!"); console.log(err); });
    });
}
