import "./Hero.css";

export default function Hero() {
  return (
    <section className="hero">
      <div className="hero-text">
        <span className="hero-tag">New Collection — Spring 2025</span>
        <h1 className="hero-title">
          Objects made<br /><em>with intention</em>
        </h1>
        <p className="hero-sub">
          Curated goods for slow living. Each piece chosen for craft, longevity, and quiet beauty.
        </p>
        <a href="#products" className="hero-cta">Explore the collection</a>
      </div>
      <div className="hero-visual">
        <div className="hero-img-wrap">
          <img src="https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=800&q=85" alt="Handcrafted ceramics" />
        </div>
        <div className="hero-accent-img">
          <img src="https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=400&q=80" alt="Interior detail" />
        </div>
      </div>
    </section>
  );
}
