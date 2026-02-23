import "./Navbar.css";

export default function Navbar({ cartCount, onCartClick }) {
  return (
    <nav className="navbar">
      <div className="navbar-inner">
        <div className="nav-links">
          <a href="#">Shop</a>
          <a href="#">About</a>
        </div>
        <a className="nav-logo" href="#">MAISON<span>·</span>TERRA</a>
        <div className="nav-right">
          <a href="#">Journal</a>
          <button className="cart-btn" onClick={onCartClick}>
            Bag
            {cartCount > 0 && <span className="cart-badge">{cartCount}</span>}
          </button>
        </div>
      </div>
    </nav>
  );
}
