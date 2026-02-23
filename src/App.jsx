import { useState, useEffect } from "react";
import Navbar from "./components/Navbar";
import Hero from "./components/Hero";
import ProductGrid from "./components/ProductGrid";
import Cart from "./components/Cart";
import "./App.css";

const API_BASE = import.meta.env.VITE_API_URL || "http://localhost:8080/api";

export default function App() {
  const [products, setProducts] = useState([]);
  const [cart, setCart] = useState([]);
  const [cartOpen, setCartOpen] = useState(false);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetch(`${API_BASE}/products`)
      .then((r) => r.json())
      .then((data) => { setProducts(data); setLoading(false); })
      .catch(() => {
        // Fallback mock data for demo
        setProducts(MOCK_PRODUCTS);
        setLoading(false);
      });
  }, []);

  const addToCart = (product) => {
    setCart((prev) => {
      const existing = prev.find((i) => i.id === product.id);
      if (existing) return prev.map((i) => i.id === product.id ? { ...i, qty: i.qty + 1 } : i);
      return [...prev, { ...product, qty: 1 }];
    });
    setCartOpen(true);
  };

  const removeFromCart = (id) => setCart((prev) => prev.filter((i) => i.id !== id));
  const updateQty = (id, qty) => {
    if (qty < 1) return removeFromCart(id);
    setCart((prev) => prev.map((i) => i.id === id ? { ...i, qty } : i));
  };
  const cartCount = cart.reduce((s, i) => s + i.qty, 0);

  return (
    <div className="app">
      <Navbar cartCount={cartCount} onCartClick={() => setCartOpen(true)} />
      <Hero />
      <ProductGrid products={products} loading={loading} onAddToCart={addToCart} />
      <Cart
        open={cartOpen}
        items={cart}
        onClose={() => setCartOpen(false)}
        onRemove={removeFromCart}
        onUpdateQty={updateQty}
      />
    </div>
  );
}

const MOCK_PRODUCTS = [
  { id: 1, name: "Obsidian Vessel", price: 129, category: "Ceramics", image: "https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&q=80", description: "Hand-thrown stoneware, matte black glaze" },
  { id: 2, name: "Linen Field Tote", price: 89, category: "Bags", image: "https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&q=80", description: "Natural linen, reinforced base" },
  { id: 3, name: "Copper Pour-Over", price: 210, category: "Kitchen", image: "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=400&q=80", description: "Solid copper, swan neck spout" },
  { id: 4, name: "Stone Desk Lamp", price: 345, category: "Lighting", image: "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=400&q=80", description: "Travertine base, brass arm" },
  { id: 5, name: "Woven Wall Panel", price: 195, category: "Decor", image: "https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400&q=80", description: "Handwoven wool, natural dyes" },
  { id: 6, name: "Cedar Incense Set", price: 64, category: "Wellness", image: "https://images.unsplash.com/photo-1599446467654-91f6c0c6df5c?w=400&q=80", description: "Aged cedar, hand-rolled" },
];
