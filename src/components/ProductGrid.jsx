import "./ProductGrid.css";

export default function ProductGrid({ products, loading, onAddToCart }) {
  return (
    <section className="product-section" id="products">
      <div className="section-header">
        <span className="section-tag">The Collection</span>
        <h2 className="section-title">Carefully chosen,<br /><em>carefully made</em></h2>
      </div>
      <div className="product-grid">
        {loading
          ? Array(6).fill(0).map((_, i) => <div key={i} className="product-skeleton" />)
          : products.map((p, i) => (
              <ProductCard key={p.id} product={p} index={i} onAddToCart={onAddToCart} />
            ))}
      </div>
    </section>
  );
}

function ProductCard({ product, index, onAddToCart }) {
  return (
    <article
      className="product-card"
      style={{ animationDelay: `${index * 0.08}s` }}
    >
      <div className="card-image">
        <img src={product.image} alt={product.name} loading="lazy" />
        <div className="card-overlay">
          <button className="add-btn" onClick={() => onAddToCart(product)}>
            Add to Bag
          </button>
        </div>
      </div>
      <div className="card-info">
        <span className="card-category">{product.category}</span>
        <h3 className="card-name">{product.name}</h3>
        <p className="card-desc">{product.description}</p>
        <div className="card-footer">
          <span className="card-price">${product.price}</span>
          <button className="card-add-mobile" onClick={() => onAddToCart(product)}>+</button>
        </div>
      </div>
    </article>
  );
}
