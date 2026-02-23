import "./Cart.css";

export default function Cart({ open, items, onClose, onRemove, onUpdateQty }) {
  const total = items.reduce((s, i) => s + i.price * i.qty, 0);

  if (!open) return null;

  return (
    <>
      <div className="overlay" onClick={onClose} />
      <aside className="cart">
        <div className="cart-header">
          <h2 className="cart-title">Your Bag <span>({items.length})</span></h2>
          <button className="cart-close" onClick={onClose}>✕</button>
        </div>

        {items.length === 0 ? (
          <div className="cart-empty">
            <p>Your bag is empty.</p>
            <button onClick={onClose} className="continue-btn">Continue shopping</button>
          </div>
        ) : (
          <>
            <ul className="cart-items">
              {items.map((item) => (
                <li key={item.id} className="cart-item">
                  <img src={item.image} alt={item.name} />
                  <div className="item-info">
                    <span className="item-category">{item.category}</span>
                    <h4 className="item-name">{item.name}</h4>
                    <div className="item-controls">
                      <div className="qty-control">
                        <button onClick={() => onUpdateQty(item.id, item.qty - 1)}>−</button>
                        <span>{item.qty}</span>
                        <button onClick={() => onUpdateQty(item.id, item.qty + 1)}>+</button>
                      </div>
                      <span className="item-price">${item.price * item.qty}</span>
                    </div>
                    <button className="remove-btn" onClick={() => onRemove(item.id)}>Remove</button>
                  </div>
                </li>
              ))}
            </ul>
            <div className="cart-footer">
              <div className="cart-total">
                <span>Total</span>
                <span>${total}</span>
              </div>
              <button className="checkout-btn">Proceed to Checkout</button>
              <p className="cart-note">Shipping and taxes calculated at checkout.</p>
            </div>
          </>
        )}
      </aside>
    </>
  );
}
