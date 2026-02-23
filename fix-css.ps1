# Run this from anywhere - it fixes the missing CSS files
$frontend = "C:\Users\srina\OneDrive\Desktop\ecommerce-frontend"
$files = "C:\Users\srina\OneDrive\Desktop\files"

# Create App.css
$appCss = @'
@import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,600;1,400&family=DM+Sans:wght@300;400;500&display=swap');

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
  --ink: #1a1714;
  --bone: #f5f0e8;
  --sand: #d4c5a9;
  --rust: #b5401e;
  --cream: #faf7f2;
  --muted: #7a7168;
  --border: rgba(26,23,20,0.12);
  --serif: 'Playfair Display', Georgia, serif;
  --sans: 'DM Sans', system-ui, sans-serif;
}

html { scroll-behavior: smooth; }

body {
  font-family: var(--sans);
  background: var(--cream);
  color: var(--ink);
  font-size: 15px;
  line-height: 1.6;
  -webkit-font-smoothing: antialiased;
}

.app { min-height: 100vh; }

::-webkit-scrollbar { width: 6px; }
::-webkit-scrollbar-track { background: var(--bone); }
::-webkit-scrollbar-thumb { background: var(--sand); border-radius: 3px; }

.overlay {
  position: fixed; inset: 0;
  background: rgba(26,23,20,0.4);
  backdrop-filter: blur(2px);
  z-index: 90;
  animation: fadeIn 0.2s ease;
}

@keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
@keyframes slideLeft { from { transform: translateX(100%); } to { transform: translateX(0); } }
@keyframes slideUp { from { transform: translateY(30px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
'@
Set-Content "$frontend\src\App.css" $appCss

# Create Navbar.css
$navbarCss = @'
.navbar {
  position: sticky; top: 0; z-index: 80;
  background: var(--cream);
  border-bottom: 1px solid var(--border);
  padding: 0 2.5rem;
}
.navbar-inner {
  display: flex; align-items: center; justify-content: space-between;
  max-width: 1320px; margin: 0 auto; height: 64px;
}
.nav-links, .nav-right { display: flex; align-items: center; gap: 2rem; flex: 1; }
.nav-right { justify-content: flex-end; }
.navbar a {
  font-family: var(--sans); font-size: 12px; letter-spacing: 0.12em;
  text-transform: uppercase; color: var(--muted); text-decoration: none; transition: color 0.2s;
}
.navbar a:hover { color: var(--ink); }
.nav-logo {
  font-family: var(--serif); font-size: 17px; font-weight: 600;
  letter-spacing: 0.08em; color: var(--ink) !important;
  text-transform: uppercase; text-decoration: none; white-space: nowrap;
}
.nav-logo span { color: var(--rust); margin: 0 2px; }
.cart-btn {
  font-family: var(--sans); font-size: 12px; letter-spacing: 0.12em;
  text-transform: uppercase; color: var(--muted); background: none;
  border: none; cursor: pointer; position: relative; padding: 0; transition: color 0.2s;
}
.cart-btn:hover { color: var(--ink); }
.cart-badge {
  position: absolute; top: -8px; right: -12px;
  background: var(--rust); color: white; font-size: 10px;
  width: 16px; height: 16px; border-radius: 50%;
  display: flex; align-items: center; justify-content: center; font-weight: 500;
}
'@
Set-Content "$frontend\src\components\Navbar.css" $navbarCss

# Create Hero.css
$heroCss = @'
.hero {
  display: grid; grid-template-columns: 1fr 1fr;
  min-height: calc(100vh - 64px);
  max-width: 1320px; margin: 0 auto;
  padding: 0 2.5rem; gap: 4rem; align-items: center;
}
.hero-text { padding: 4rem 0; animation: slideUp 0.8s ease both; }
.hero-tag { display: inline-block; font-size: 11px; letter-spacing: 0.18em; text-transform: uppercase; color: var(--rust); margin-bottom: 1.5rem; }
.hero-title { font-family: var(--serif); font-size: clamp(3rem, 5vw, 5rem); line-height: 1.1; font-weight: 400; color: var(--ink); margin-bottom: 1.5rem; }
.hero-title em { font-style: italic; color: var(--rust); }
.hero-sub { font-size: 16px; color: var(--muted); max-width: 380px; line-height: 1.7; margin-bottom: 2.5rem; font-weight: 300; }
.hero-cta { display: inline-flex; align-items: center; gap: 0.75rem; font-size: 12px; letter-spacing: 0.14em; text-transform: uppercase; color: var(--ink); text-decoration: none; border-bottom: 1px solid var(--ink); padding-bottom: 4px; transition: color 0.2s, border-color 0.2s; }
.hero-cta:hover { color: var(--rust); border-color: var(--rust); }
.hero-cta::after { content: "->"; }
.hero-visual { position: relative; height: 620px; animation: slideUp 0.8s 0.15s ease both; }
.hero-img-wrap { position: absolute; top: 0; left: 10%; width: 85%; height: 80%; border-radius: 2px; overflow: hidden; }
.hero-img-wrap img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.6s ease; }
.hero-img-wrap:hover img { transform: scale(1.03); }
.hero-accent-img { position: absolute; bottom: 0; left: 0; width: 42%; height: 42%; border-radius: 2px; overflow: hidden; border: 6px solid var(--cream); }
.hero-accent-img img { width: 100%; height: 100%; object-fit: cover; }
@media (max-width: 768px) {
  .hero { grid-template-columns: 1fr; min-height: auto; padding: 2rem 1.25rem 3rem; gap: 2.5rem; }
  .hero-visual { height: 360px; }
}
'@
Set-Content "$frontend\src\components\Hero.css" $heroCss

# Create ProductGrid.css
$productCss = @'
.product-section { padding: 6rem 2.5rem; max-width: 1320px; margin: 0 auto; }
.section-header { margin-bottom: 3.5rem; display: flex; flex-direction: column; gap: 0.75rem; }
.section-tag { font-size: 11px; letter-spacing: 0.18em; text-transform: uppercase; color: var(--rust); }
.section-title { font-family: var(--serif); font-size: clamp(2rem, 3.5vw, 3rem); font-weight: 400; line-height: 1.15; color: var(--ink); }
.section-title em { font-style: italic; color: var(--rust); }
.product-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 1.5rem 2rem; }
.product-card { animation: slideUp 0.6s ease both; }
.card-image { position: relative; overflow: hidden; border-radius: 2px; aspect-ratio: 3/4; background: var(--bone); }
.card-image img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
.product-card:hover .card-image img { transform: scale(1.06); }
.card-overlay { position: absolute; inset: 0; background: rgba(26,23,20,0.25); display: flex; align-items: flex-end; padding: 1.25rem; opacity: 0; transition: opacity 0.3s ease; }
.product-card:hover .card-overlay { opacity: 1; }
.add-btn { width: 100%; background: var(--cream); color: var(--ink); border: none; padding: 0.75rem; font-family: var(--sans); font-size: 12px; letter-spacing: 0.1em; text-transform: uppercase; cursor: pointer; transition: background 0.2s, color 0.2s; border-radius: 1px; }
.add-btn:hover { background: var(--ink); color: var(--cream); }
.card-info { padding: 1rem 0 0.5rem; }
.card-category { font-size: 10px; letter-spacing: 0.14em; text-transform: uppercase; color: var(--muted); }
.card-name { font-family: var(--serif); font-size: 1.15rem; font-weight: 400; color: var(--ink); margin: 0.25rem 0 0.3rem; }
.card-desc { font-size: 13px; color: var(--muted); font-weight: 300; line-height: 1.5; }
.card-footer { display: flex; align-items: center; justify-content: space-between; margin-top: 0.75rem; }
.card-price { font-family: var(--serif); font-size: 1rem; color: var(--ink); }
.card-add-mobile { display: none; width: 28px; height: 28px; background: var(--ink); color: var(--cream); border: none; border-radius: 50%; font-size: 18px; cursor: pointer; align-items: center; justify-content: center; transition: background 0.2s; }
.card-add-mobile:hover { background: var(--rust); }
.product-skeleton { aspect-ratio: 3/4; background: linear-gradient(90deg, var(--bone) 25%, var(--sand) 50%, var(--bone) 75%); background-size: 200% 100%; animation: shimmer 1.4s infinite; border-radius: 2px; }
@keyframes shimmer { 0% { background-position: 200% 0; } 100% { background-position: -200% 0; } }
@media (max-width: 900px) { .product-grid { grid-template-columns: repeat(2, 1fr); } .card-add-mobile { display: flex; } .card-overlay { display: none; } }
@media (max-width: 540px) { .product-section { padding: 3rem 1.25rem; } .product-grid { grid-template-columns: 1fr; gap: 2rem; } .card-image { aspect-ratio: 4/3; } }
'@
Set-Content "$frontend\src\components\ProductGrid.css" $productCss

# Create Cart.css
$cartCss = @'
.cart { position: fixed; top: 0; right: 0; bottom: 0; width: 420px; background: var(--cream); z-index: 100; display: flex; flex-direction: column; border-left: 1px solid var(--border); animation: slideLeft 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94); }
.cart-header { display: flex; align-items: center; justify-content: space-between; padding: 1.5rem 1.75rem; border-bottom: 1px solid var(--border); }
.cart-title { font-family: var(--serif); font-size: 1.25rem; font-weight: 400; }
.cart-title span { font-family: var(--sans); font-size: 0.9rem; color: var(--muted); font-weight: 300; }
.cart-close { background: none; border: none; font-size: 14px; color: var(--muted); cursor: pointer; padding: 4px 8px; transition: color 0.2s; }
.cart-close:hover { color: var(--ink); }
.cart-empty { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 1.5rem; color: var(--muted); font-size: 15px; }
.continue-btn { font-size: 11px; letter-spacing: 0.14em; text-transform: uppercase; background: none; border: 1px solid var(--border); cursor: pointer; padding: 0.6rem 1.25rem; color: var(--ink); transition: all 0.2s; }
.continue-btn:hover { border-color: var(--ink); }
.cart-items { flex: 1; overflow-y: auto; list-style: none; padding: 1rem 1.75rem; display: flex; flex-direction: column; gap: 1.25rem; }
.cart-item { display: flex; gap: 1rem; padding-bottom: 1.25rem; border-bottom: 1px solid var(--border); }
.cart-item:last-child { border-bottom: none; }
.cart-item img { width: 72px; height: 88px; object-fit: cover; border-radius: 1px; flex-shrink: 0; }
.item-info { flex: 1; display: flex; flex-direction: column; gap: 0.2rem; }
.item-category { font-size: 10px; letter-spacing: 0.12em; text-transform: uppercase; color: var(--muted); }
.item-name { font-family: var(--serif); font-size: 0.95rem; font-weight: 400; }
.item-controls { display: flex; align-items: center; justify-content: space-between; margin-top: 0.5rem; }
.qty-control { display: flex; align-items: center; gap: 0.75rem; }
.qty-control button { background: none; border: 1px solid var(--border); width: 24px; height: 24px; cursor: pointer; font-size: 14px; color: var(--ink); transition: all 0.15s; border-radius: 1px; }
.qty-control button:hover { border-color: var(--ink); }
.qty-control span { font-size: 14px; min-width: 20px; text-align: center; }
.item-price { font-family: var(--serif); font-size: 0.95rem; }
.remove-btn { background: none; border: none; cursor: pointer; font-size: 11px; letter-spacing: 0.08em; color: var(--muted); text-transform: uppercase; padding: 0; margin-top: 0.4rem; text-align: left; text-decoration: underline; transition: color 0.2s; }
.remove-btn:hover { color: var(--rust); }
.cart-footer { padding: 1.5rem 1.75rem; border-top: 1px solid var(--border); display: flex; flex-direction: column; gap: 1rem; }
.cart-total { display: flex; justify-content: space-between; font-family: var(--serif); font-size: 1.1rem; }
.checkout-btn { width: 100%; background: var(--ink); color: var(--cream); border: none; padding: 1rem; font-family: var(--sans); font-size: 12px; letter-spacing: 0.14em; text-transform: uppercase; cursor: pointer; transition: background 0.2s; border-radius: 1px; }
.checkout-btn:hover { background: var(--rust); }
.cart-note { font-size: 12px; color: var(--muted); text-align: center; line-height: 1.5; }
@media (max-width: 480px) { .cart { width: 100%; } }
'@
Set-Content "$frontend\src\components\Cart.css" $cartCss

Write-Host ""
Write-Host "✅ All CSS files created!" -ForegroundColor Green
Write-Host "Go back to your browser - the site should load now!" -ForegroundColor Cyan
