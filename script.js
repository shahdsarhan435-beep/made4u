

// 1. كود الصفحة الرئيسية (collections) - خاص بالفلترة والصفحات

const filterButtons = document.querySelectorAll('.filter-btn');
const paginationContainer = document.querySelector('.pagination-buttons');

let currentFilter = 'all';
let currentPage = 1;
let cardsPerPage = 10; 

// دالة لتوليد بطاقة منتج HTML بناءً على بيانات المنتج 
function createCardHTML(product) {
    return `
        <div class="card" data-category="${product.category}" data-product-id="${product.id}">
            <div class="card__content">
                <img class="a" src="${product.image}" alt="${product.name}" class="product-img">
                <div class="info">
                    <span class="price">${product.price} EGP</span>
                    <button class="add-to-cart"
                            data-id="${product.id}"
                            data-name="${product.name}"
                            data-price="${product.price}"
                            data-image="${product.image}"
                            data-sizes="${product.sizes.split(',')[0] || ''}" 
                            title="Add to Cart">
                        <i class="fa-solid fa-cart-shopping cart-icon"></i>
                    </button>
                </div>
                <a href="details.html" class="btn-seller">Details</a>
            </div>
        </div>
    `;
}

// دالة لحساب عدد البطاقات في الصفحة بناءً على عرض الشاشة الحالي 
function calculateCardsPerPage() {
    const width = window.innerWidth;
    
    if (width >= 1200) {
        return 10; 
    } else if (width >= 992) {
        return 12; 
    } else if (width >= 768) {
        return 9; 
    } else if (width >= 480) {
        return 8; 
    } else {
        return 5; 
    }
}

// ** NEW: دالة لتوليد نطاق محدود من أزرار الصفحات مع إضافة علامة "..." **
function renderPaginationButtons(totalPages) {
    if (!paginationContainer) return;
    paginationContainer.innerHTML = ''; 

    if (totalPages <= 1) {
        return; 
    }

    const maxDisplayButtons = 7; // الحد الأقصى للأزرار التي نريد عرضها
    const boundaryPages = 1;     // عدد الأزرار التي تعرض في البداية والنهاية
    const neighborhoodPages = 2; // عدد الأزرار حول الصفحة الحالية

    // دالة مساعدة لإنشاء زر وإضافة مُستمع الحدث
    const addButton = (page, text = page) => {
        const btn = document.createElement('button');
        btn.className = 'page-btn';
        btn.textContent = text;
        
        if (page === currentPage) {
            btn.classList.add('active');
        }
        
        if (text === '...') {
             // تعطيل زر النقاط
            btn.setAttribute('disabled', 'disabled');
        } else {
            btn.addEventListener('click', () => {
                currentPage = page;
                renderProductCards(); 
            });
        }
        paginationContainer.appendChild(btn);
    };


    if (totalPages <= maxDisplayButtons) {
        // إذا كان العدد الإجمالي صغيرًا، نعرض جميع الأزرار
        for (let i = 1; i <= totalPages; i++) {
            addButton(i);
        }
    } else {
        // العدد كبير: عرض نطاق محدود
        
        // 1. عرض زر الصفحة الأولى
        addButton(1);

        // حساب بداية ونهاية النطاق الأوسط
        let start = Math.max(boundaryPages + 1, currentPage - neighborhoodPages);
        let end = Math.min(totalPages - boundaryPages, currentPage + neighborhoodPages);

        // إذا كانت الصفحة الحالية قريبة جداً من البداية، عدّل النطاق
        if (currentPage <= neighborhoodPages + boundaryPages) {
            end = maxDisplayButtons - boundaryPages;
            start = boundaryPages + 1;
        } 
        
        // إذا كانت الصفحة الحالية قريبة جداً من النهاية، عدّل النطاق
        if (currentPage > totalPages - (neighborhoodPages + boundaryPages)) {
            start = totalPages - (maxDisplayButtons - boundaryPages - 1);
            end = totalPages - boundaryPages;
        }

        // 2. عرض علامات النقاط (قبل النطاق الأوسط)
        if (start > boundaryPages + 1) {
            addButton(start - 1, '...');
        }

        // 3. عرض النطاق الأوسط
        for (let i = start; i <= end; i++) {
            addButton(i);
        }

        // 4. عرض علامات النقاط (بعد النطاق الأوسط)
        if (end < totalPages - boundaryPages) {
            addButton(end + 1, '...');
        }

        // 5. عرض زر الصفحة الأخيرة (إذا لم يتم تضمينه بالفعل)
        if (end < totalPages) {
            addButton(totalPages);
        }
    }
}


// الدالة الرئيسية: لفلترة المنتجات وتوليد وعرض البطاقات 
function renderProductCards() {
    const cardsFrame = document.querySelector('.cards-frame');
    if (!cardsFrame) return; 

    // 1. الفلترة
    const filteredProducts = allProducts.filter(product => {
        return currentFilter === 'all' || product.category === currentFilter;
    });

    const totalPages = Math.ceil(filteredProducts.length / cardsPerPage);

    // 2. تحديث رقم الصفحة الحالية
    if (currentPage > totalPages && totalPages > 0) {
        currentPage = totalPages;
    } else if (totalPages === 0) {
        currentPage = 1;
    }

    // 3. تحديد المنتجات المراد عرضها في الصفحة الحالية
    const start = (currentPage - 1) * cardsPerPage;
    const end = start + cardsPerPage;
    const productsToDisplay = filteredProducts.slice(start, end);
    
    // 4. توليد وتثبيت HTML البطاقات
    const newCardsHTML = productsToDisplay.map(product => createCardHTML(product)).join('');
    cardsFrame.innerHTML = newCardsHTML;

    // 5. توليد أزرار الصفحات ديناميكيًا (المنطق الجديد)
    renderPaginationButtons(totalPages);
}

// معالج أحداث الفلتر
filterButtons.forEach(btn => {
    btn.addEventListener('click', () => {
        filterButtons.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        currentFilter = btn.dataset.filter;
        currentPage = 1; // إعادة التعيين للصفحة الأولى
        renderProductCards(); 
    });
});


// عند تحميل الصفحة ولتعديل عدد الكروت مع تغيير حجم الشاشة
if(document.querySelector('.second-section')) {
    window.addEventListener('resize', () => {
        cardsPerPage = calculateCardsPerPage(); // التحديث الديناميكي
        renderProductCards(); // إعادة العرض
    });
    
    document.addEventListener('DOMContentLoaded', () => {
        cardsPerPage = calculateCardsPerPage(); // التحديد الأولي
        renderProductCards(); // العرض الأولي
    }); 
}

// ===============================================
// 5. كود القائمة الجانبية (Sidebar)
// ===============================================
const menuToggle = document.querySelector('.menu-toggle');
const sidebar = document.querySelector('.sidebar');
const sidebarClose = document.querySelector('.sidebar-close');
const sidebarLinks = document.querySelectorAll('.sidebar a');

if (menuToggle && sidebar && sidebarClose) {
    function toggleSidebar() {
        sidebar.classList.toggle('open');
    }

    menuToggle.addEventListener('click', toggleSidebar);
    sidebarClose.addEventListener('click', toggleSidebar);

    sidebarLinks.forEach(link => {
        link.addEventListener('click', () => {
            if (sidebar.classList.contains('open')) {
                sidebar.classList.remove('open');
            }
        });
    });
}
document.addEventListener('click', function(e){
    const cartBtn = e.target.closest('.add-to-cart');

    if(cartBtn){

        const id = cartBtn.dataset.id;
        const product = allProducts.find(p => p.id === id);

        let cart = JSON.parse(localStorage.getItem("cart")) || [];

        const exists = cart.find(item => item.id === product.id);

        if(exists){
            exists.qty += 1;
        } else {
            cart.push({...product, qty: 1});
        }

        localStorage.setItem("cart", JSON.stringify(cart));

        showToast("✅ تمت إضافة المنتج للسلة");
    }
});


// إشعار بسيط بدون ما يبوظ أي ستايل
function showToast(message) {
    const toast = document.createElement('div');
    toast.textContent = message;

    toast.style.position = "fixed";
    toast.style.bottom = "30px";
    toast.style.right = "30px";
    toast.style.background = "#333";
    toast.style.color = "#fff";
    toast.style.padding = "10px 15px";
    toast.style.borderRadius = "5px";
    toast.style.zIndex = "9999";
    toast.style.fontSize = "14px";
    toast.style.boxShadow = "0 0 10px rgba(0,0,0,0.2)";

    document.body.appendChild(toast);

    setTimeout(() => toast.remove(), 2000);
}


