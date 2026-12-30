const API = 'http://localhost:5000/api';

function getCart() {
    return JSON.parse(localStorage.getItem('cart')) || [];
}

function saveCart(cart) {
    localStorage.setItem('cart', JSON.stringify(cart));
    updateCartCount();
}

function addToCart(product) {
    const cart = getCart();
    const existing = cart.find(item => item.id === product.id);
    if (existing) {
        existing.quantity += 1;
    } else {
        cart.push({
            id: product.id,
            name: product.name,
            price: Number(product.price),
            image_url: product.image_url,
            quantity: 1
        });
    }
    saveCart(cart);
    alert(`${product.name} added to cart!`);
}

function updateCartCount() {
    const badge = document.getElementById('cart-count');
    if (badge) {
        const count = getCart().reduce((sum, item) => sum + item.quantity, 0);
        badge.textContent = count;
    }
}

function updateNavbarAuth() {
    const authLink = document.getElementById('auth-link');
    const token = localStorage.getItem('token');
    const user = JSON.parse(localStorage.getItem('user'));

    if (!authLink) return;
    if (token && user) {
        authLink.textContent = `Logout (${user.name})`;
        authLink.href = '#';
        authLink.onclick = (e) => {
            e.preventDefault();
            localStorage.removeItem('token');
            localStorage.removeItem('user');
            window.location.href = 'index.html';
        };
    } else {
        authLink.textContent = 'Login / Register';
        authLink.href = 'auth.html';
    }
}

document.addEventListener('DOMContentLoaded', () => {
    updateCartCount();
    updateNavbarAuth();
});