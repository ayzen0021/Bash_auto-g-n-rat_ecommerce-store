#!/usr/bin/env node

// g.js - Rosa Store Complete Website Builder
const fs = require('fs');
const { execSync } = require('child_process');

console.log('🚀 Building Rosa Store for Hostinger...');

const projectDir = 'rosa-store-hostinger';

// Clean and create directory
if (fs.existsSync(projectDir)) {
  fs.rmSync(projectDir, { recursive: true, force: true });
}
fs.mkdirSync(projectDir);
process.chdir(projectDir);

// Create directories
['src/components', 'src/pages', 'src/store', 'src/data', 'dist'].forEach(d => {
  fs.mkdirSync(d, { recursive: true });
});

// ============ 1. package.json ============
fs.writeFileSync('package.json', JSON.stringify({
  name: "rosa-store",
  version: "1.0.0",
  main: "server.js",
  scripts: {
    "start": "node server.js",
    "build": "vite build",
    "postinstall": "npm run build"
  },
  dependencies: {
    "express": "^4.18.2",
    "cors": "^2.8.5",
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-router-dom": "^6.20.0",
    "zustand": "^4.4.7",
    "react-hot-toast": "^2.4.1",
    "lucide-react": "^0.294.0"
  },
  devDependencies: {
    "@vitejs/plugin-react": "^4.2.0",
    "vite": "^5.0.10",
    "tailwindcss": "^3.3.6",
    "autoprefixer": "^10.4.16",
    "postcss": "^8.4.32"
  }
}, null, 2));

// ============ 2. server.js ============
fs.writeFileSync('server.js', `
const express = require('express');
const path = require('path');
const cors = require('cors');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());
app.use(express.static('dist'));

app.post('/api/shipping/quote', (req, res) => {
  res.json({ cost: 35, deliveryDays: 3 });
});

app.get('/api/shipping/track/:id', (req, res) => {
  res.json({ status: 'Shipped', estimatedDelivery: '2024-12-20' });
});

app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'dist', 'index.html'));
});

app.listen(PORT, () => console.log(\`Server running on port \${PORT}\`));
`);

// ============ 3. vite.config.js ============
fs.writeFileSync('vite.config.js', `
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  build: { outDir: 'dist' },
  server: { proxy: { '/api': 'http://localhost:3000' } }
});
`);

// ============ 4. tailwind.config.js ============
fs.writeFileSync('tailwind.config.js', `
module.exports = {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        primary: '#8B5E3C',
        secondary: '#D4AF37',
        background: '#FFF9F5',
        text: '#2C1810'
      }
    }
  },
  plugins: []
};
`);

// ============ 5. postcss.config.js ============
fs.writeFileSync('postcss.config.js', `
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {}
  }
};
`);

// ============ 6. index.html ============
fs.writeFileSync('index.html', `
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Rosa Store - Moroccan Traditional Wear</title>
</head>
<body>
  <div id="root"></div>
  <script type="module" src="/src/main.jsx"></script>
</body>
</html>
`);

// ============ 7. src/main.jsx ============
fs.writeFileSync('src/main.jsx', `
import React from 'react';
import ReactDOM from 'react-dom/client';
import { BrowserRouter } from 'react-router-dom';
import App from './App';
import './index.css';

ReactDOM.createRoot(document.getElementById('root')).render(
  <BrowserRouter>
    <App />
  </BrowserRouter>
);
`);

// ============ 8. src/index.css ============
fs.writeFileSync('src/index.css', `
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer components {
  .container-custom {
    @apply max-w-7xl mx-auto px-4 sm:px-6 lg:px-8;
  }
  .btn-primary {
    @apply bg-[#8B5E3C] text-white px-6 py-3 rounded-lg hover:bg-opacity-90 transition;
  }
}
`);

// ============ 9. src/App.jsx ============
fs.writeFileSync('src/App.jsx', `
import React from 'react';
import { Routes, Route } from 'react-router-dom';
import { Toaster } from 'react-hot-toast';
import Header from './components/Header';
import Footer from './components/Footer';
import Home from './pages/Home';
import Products from './pages/Products';
import ProductDetail from './pages/ProductDetail';
import Cart from './pages/Cart';
import Checkout from './pages/Checkout';
import Account from './pages/Account';
import TrackOrder from './pages/TrackOrder';

function App() {
  return (
    <>
      <Toaster position="top-right" />
      <Header />
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/products" element={<Products />} />
        <Route path="/product/:id" element={<ProductDetail />} />
        <Route path="/cart" element={<Cart />} />
        <Route path="/checkout" element={<Checkout />} />
        <Route path="/account" element={<Account />} />
        <Route path="/track-order" element={<TrackOrder />} />
      </Routes>
      <Footer />
    </>
  );
}

export default App;
`);

// ============ 10. src/data/mockData.js ============
fs.writeFileSync('src/data/mockData.js', `
export const products = [
  { id: "1", name: "Handmade Takchita Caftan", category: "caftan", price: 1850, oldPrice: 2500, image: "https://placehold.co/400x500/8B5E3C/white?text=Caftan", sizes: ["36","38","40"], colors: ["Gold","Emerald"], isBestSeller: true, rating: 4.8, description: "Beautiful Moroccan caftan" },
  { id: "2", name: "Wool Winter Jellaba", category: "jellaba", price: 980, image: "https://placehold.co/400x500/8B5E3C/white?text=Jellaba", sizes: ["38","40","42"], colors: ["Navy","Charcoal"], isBestSeller: true, rating: 4.7, description: "Warm winter jellaba" },
  { id: "3", name: "Cape Style Abaya", category: "abaya", price: 890, oldPrice: 1200, image: "https://placehold.co/400x500/8B5E3C/white?text=Abaya", sizes: ["S","M","L"], colors: ["Black","Navy"], isBestSeller: true, rating: 4.9, description: "Elegant cape abaya" },
  { id: "4", name: "Mansouria Caftan", category: "caftan", price: 3200, image: "https://placehold.co/400x500/8B5E3C/white?text=Mansouria", sizes: ["36","38","40"], colors: ["Gold","Ivory"], rating: 5.0, description: "Luxury Mansouria style" }
];

export const getProductById = (id) => products.find(p => p.id === id);
export const getBestSellers = () => products.filter(p => p.isBestSeller);
`);

// ============ 11. src/store/cartStore.js ============
fs.writeFileSync('src/store/cartStore.js', `
import { create } from 'zustand';
import { persist } from 'zustand/middleware';
import toast from 'react-hot-toast';

const useCartStore = create(persist((set, get) => ({
  items: [],
  addToCart: (product, size, color, qty = 1) => {
    const existing = get().items.find(i => i.id === product.id && i.size === size);
    if (existing) {
      set({ items: get().items.map(i => i.id === product.id && i.size === size ? { ...i, quantity: i.quantity + qty } : i) });
      toast.success(\`Added another \${product.name}\`);
    } else {
      set({ items: [...get().items, { ...product, quantity: qty, size, color }] });
      toast.success(\`\${product.name} added\`);
    }
  },
  removeFromCart: (id) => {
    set({ items: get().items.filter(i => i.id !== id) });
    toast.success('Removed');
  },
  updateQuantity: (id, qty) => {
    if (qty < 1) return;
    set({ items: get().items.map(i => i.id === id ? { ...i, quantity: qty } : i) });
  },
  cartTotal: () => get().items.reduce((t, i) => t + (i.price * i.quantity), 0),
  clearCart: () => set({ items: [] }),
  itemCount: () => get().items.reduce((c, i) => c + i.quantity, 0)
}), { name: 'cart' }));

export default useCartStore;
`);

// ============ 12. src/components/Header.jsx ============
fs.writeFileSync('src/components/Header.jsx', `
import React from 'react';
import { Link } from 'react-router-dom';
import { ShoppingCart, User } from 'lucide-react';
import useCartStore from '../store/cartStore';

const Header = () => {
  const count = useCartStore(s => s.itemCount());
  return (
    <header className="bg-white shadow-md sticky top-0 z-50">
      <div className="container-custom py-4 flex justify-between items-center">
        <Link to="/" className="text-2xl font-bold text-[#8B5E3C]">Rosa Store</Link>
        <div className="flex gap-6">
          <Link to="/products">Products</Link>
          <Link to="/account">Account</Link>
          <Link to="/track-order">Track</Link>
          <Link to="/cart" className="relative">
            <ShoppingCart />
            {count > 0 && <span className="absolute -top-2 -right-2 bg-[#D4AF37] text-xs rounded-full px-1">{count}</span>}
          </Link>
        </div>
      </div>
    </header>
  );
};
export default Header;
`);

// ============ 13. src/components/Footer.jsx ============
fs.writeFileSync('src/components/Footer.jsx', `
import React from 'react';

const Footer = () => {
  return (
    <footer className="bg-[#8B5E3C] text-white mt-16 py-8">
      <div className="container-custom text-center">
        <p>&copy; 2024 Rosa Store - Authentic Moroccan Traditional Wear</p>
        <p className="text-sm mt-2">Casablanca, Morocco</p>
      </div>
    </footer>
  );
};
export default Footer;
`);

// ============ 14. src/pages/Home.jsx ============
fs.writeFileSync('src/pages/Home.jsx', `
import React from 'react';
import { Link } from 'react-router-dom';
import { getBestSellers } from '../data/mockData';
import ProductCard from '../components/ProductCard';

const Home = () => {
  const bestsellers = getBestSellers();
  return (
    <div>
      <div className="h-[500px] bg-gradient-to-r from-[#8B5E3C]/20 to-[#D4AF37]/20 flex items-center justify-center">
        <div className="text-center">
          <h1 className="text-6xl font-bold text-[#8B5E3C] mb-4">Rosa Store</h1>
          <p className="text-xl mb-8">Authentic Moroccan Caftans, Jellabas & Abayas</p>
          <Link to="/products" className="btn-primary">Shop Now</Link>
        </div>
      </div>
      <div className="container-custom py-16">
        <h2 className="text-3xl font-bold text-center mb-12">Best Sellers</h2>
        <div className="grid grid-cols-1 md:grid-cols-4 gap-6">
          {bestsellers.map(p => <ProductCard key={p.id} product={p} />)}
        </div>
      </div>
    </div>
  );
};
export default Home;
`);

// ============ 15. src/components/ProductCard.jsx ============
fs.writeFileSync('src/components/ProductCard.jsx', `
import React from 'react';
import { Link } from 'react-router-dom';
import useCartStore from '../store/cartStore';

const ProductCard = ({ product }) => {
  const addToCart = useCartStore(s => s.addToCart);
  return (
    <div className="border rounded-lg overflow-hidden hover:shadow-lg transition">
      <Link to={\`/product/\${product.id}\`}>
        <img src={product.image} alt={product.name} className="w-full h-64 object-cover" />
        <div className="p-4">
          <h3 className="font-semibold">{product.name}</h3>
          <div className="flex gap-2 mt-2">
            <span className="text-[#8B5E3C] font-bold">{product.price} MAD</span>
            {product.oldPrice && <span className="line-through text-gray-400">{product.oldPrice} MAD</span>}
          </div>
          <button onClick={(e) => { e.preventDefault(); addToCart(product, product.sizes[0], product.colors[0], 1); }} className="mt-3 bg-[#8B5E3C] text-white px-4 py-2 rounded w-full">
            Add to Cart
          </button>
        </div>
      </Link>
    </div>
  );
};
export default ProductCard;
`);

// ============ 16. src/pages/Products.jsx ============
fs.writeFileSync('src/pages/Products.jsx', `
import React, { useState } from 'react';
import { products } from '../data/mockData';
import ProductCard from '../components/ProductCard';

const Products = () => {
  const [category, setCategory] = useState('all');
  const filtered = category === 'all' ? products : products.filter(p => p.category === category);
  return (
    <div className="container-custom py-8">
      <h1 className="text-3xl font-bold mb-8">All Products</h1>
      <div className="flex gap-4 mb-8">
        {['all', 'caftan', 'jellaba', 'abaya'].map(cat => (
          <button key={cat} onClick={() => setCategory(cat)} className={\`px-4 py-2 rounded \${category === cat ? 'bg-[#8B5E3C] text-white' : 'bg-gray-200'}\`}>
            {cat.toUpperCase()}
          </button>
        ))}
      </div>
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {filtered.map(p => <ProductCard key={p.id} product={p} />)}
      </div>
    </div>
  );
};
export default Products;
`);

// ============ 17. src/pages/ProductDetail.jsx ============
fs.writeFileSync('src/pages/ProductDetail.jsx', `
import React, { useState } from 'react';
import { useParams } from 'react-router-dom';
import { getProductById } from '../data/mockData';
import useCartStore from '../store/cartStore';

const ProductDetail = () => {
  const { id } = useParams();
  const product = getProductById(id);
  const addToCart = useCartStore(s => s.addToCart);
  const [size, setSize] = useState(product?.sizes[0]);
  const [color, setColor] = useState(product?.colors[0]);
  const [qty, setQty] = useState(1);

  if (!product) return <div className="container-custom py-16">Product not found</div>;

  return (
    <div className="container-custom py-8">
      <div className="grid md:grid-cols-2 gap-8">
        <img src={product.image} alt={product.name} className="w-full rounded-lg" />
        <div>
          <h1 className="text-3xl font-bold mb-4">{product.name}</h1>
          <p className="text-2xl text-[#8B5E3C] font-bold mb-4">{product.price} MAD</p>
          <p className="text-gray-600 mb-6">{product.description}</p>
          <div className="mb-4">
            <label className="block mb-2">Size</label>
            <select value={size} onChange={e => setSize(e.target.value)} className="border rounded p-2 w-32">
              {product.sizes.map(s => <option key={s}>{s}</option>)}
            </select>
          </div>
          <div className="mb-4">
            <label className="block mb-2">Color</label>
            <select value={color} onChange={e => setColor(e.target.value)} className="border rounded p-2 w-32">
              {product.colors.map(c => <option key={c}>{c}</option>)}
            </select>
          </div>
          <div className="mb-6">
            <label className="block mb-2">Quantity</label>
            <input type="number" min="1" max="5" value={qty} onChange={e => setQty(parseInt(e.target.value))} className="border rounded p-2 w-24" />
          </div>
          <button onClick={() => addToCart(product, size, color, qty)} className="btn-primary w-full">Add to Cart</button>
        </div>
      </div>
    </div>
  );
};
export default ProductDetail;
`);

// ============ 18. src/pages/Cart.jsx ============
fs.writeFileSync('src/pages/Cart.jsx', `
import React from 'react';
import { Link } from 'react-router-dom';
import { Trash2 } from 'lucide-react';
import useCartStore from '../store/cartStore';

const Cart = () => {
  const { items, removeFromCart, updateQuantity, cartTotal } = useCartStore();
  const total = cartTotal();

  if (items.length === 0) {
    return <div className="container-custom py-16 text-center"><h2 className="text-2xl mb-4">Cart is empty</h2><Link to="/products" className="btn-primary">Shop Now</Link></div>;
  }

  return (
    <div className="container-custom py-8">
      <h1 className="text-3xl font-bold mb-8">Shopping Cart</h1>
      <div className="grid md:grid-cols-3 gap-8">
        <div className="md:col-span-2">
          {items.map(item => (
            <div key={item.id} className="flex gap-4 border-b py-4">
              <img src={item.image} alt={item.name} className="w-24 h-24 object-cover" />
              <div className="flex-1">
                <h3 className="font-semibold">{item.name}</h3>
                <p>Size: {item.size} | Color: {item.color}</p>
                <p className="text-[#8B5E3C] font-bold">{item.price} MAD</p>
                <input type="number" min="1" value={item.quantity} onChange={e => updateQuantity(item.id, parseInt(e.target.value))} className="border rounded p-1 w-20 mt-2" />
              </div>
              <button onClick={() => removeFromCart(item.id)} className="text-red-500"><Trash2 /></button>
            </div>
          ))}
        </div>
        <div className="bg-gray-50 p-6 rounded-lg h-fit">
          <h3 className="text-xl font-bold mb-4">Summary</h3>
          <div className="flex justify-between mb-2"><span>Subtotal</span><span>{total} MAD</span></div>
          <div className="flex justify-between mb-2"><span>Shipping</span><span>{total > 1000 ? 'Free' : '35 MAD'}</span></div>
          <div className="border-t pt-2 font-bold flex justify-between"><span>Total</span><span>{total > 1000 ? total : total + 35} MAD</span></div>
          <Link to="/checkout" className="btn-primary block text-center mt-6">Checkout</Link>
        </div>
      </div>
    </div>
  );
};
export default Cart;
`);

// ============ 19. src/pages/Checkout.jsx ============
fs.writeFileSync('src/pages/Checkout.jsx', `
import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import useCartStore from '../store/cartStore';
import toast from 'react-hot-toast';

const Checkout = () => {
  const navigate = useNavigate();
  const { items, cartTotal, clearCart } = useCartStore();
  const [form, setForm] = useState({ name: '', email: '', address: '', city: '' });

  const handleSubmit = (e) => {
    e.preventDefault();
    clearCart();
    toast.success('Order placed!');
    navigate('/track-order');
  };

  return (
    <div className="container-custom py-8">
      <h1 className="text-3xl font-bold mb-8">Checkout</h1>
      <form onSubmit={handleSubmit} className="max-w-lg">
        <input type="text" placeholder="Full Name" className="w-full border rounded p-2 mb-4" required onChange={e => setForm({...form, name: e.target.value})} />
        <input type="email" placeholder="Email" className="w-full border rounded p-2 mb-4" required onChange={e => setForm({...form, email: e.target.value})} />
        <input type="text" placeholder="Address" className="w-full border rounded p-2 mb-4" required onChange={e => setForm({...form, address: e.target.value})} />
        <input type="text" placeholder="City" className="w-full border rounded p-2 mb-4" required onChange={e => setForm({...form, city: e.target.value})} />
        <div className="bg-gray-50 p-4 rounded mb-4">
          <p>Total: {cartTotal()} MAD</p>
        </div>
        <button type="submit" className="btn-primary w-full">Place Order</button>
      </form>
    </div>
  );
};
export default Checkout;
`);

// ============ 20. src/pages/Account.jsx ============
fs.writeFileSync('src/pages/Account.jsx', `
import React, { useState } from 'react';
import useCartStore from '../store/cartStore';

const Account = () => {
  const [isLoggedIn, setIsLoggedIn] = useState(false);
  const [email, setEmail] = useState('');

  if (!isLoggedIn) {
    return (
      <div className="container-custom py-16 max-w-md mx-auto">
        <h1 className="text-3xl font-bold mb-8">Login</h1>
        <input type="email" placeholder="Email" className="w-full border rounded p-2 mb-4" value={email} onChange={e => setEmail(e.target.value)} />
        <button onClick={() => setIsLoggedIn(true)} className="btn-primary w-full">Login</button>
      </div>
    );
  }

  return (
    <div className="container-custom py-8">
      <h1 className="text-3xl font-bold mb-8">Welcome, {email}</h1>
      <button onClick={() => setIsLoggedIn(false)} className="btn-secondary">Logout</button>
    </div>
  );
};
export default Account;
`);

// ============ 21. src/pages/TrackOrder.jsx ============
fs.writeFileSync('src/pages/TrackOrder.jsx', `
import React, { useState } from 'react';
import { Search } from 'lucide-react';
import toast from 'react-hot-toast';

const TrackOrder = () => {
  const [orderNum, setOrderNum] = useState('');
  const [tracking, setTracking] = useState(null);

  const handleTrack = (e) => {
    e.preventDefault();
    if (!orderNum) { toast.error('Enter order number'); return; }
    setTracking({ status: 'Shipped', date: '2024-12-20' });
    toast.success('Order found');
  };

  return (
    <div className="container-custom py-16">
      <h1 className="text-3xl font-bold text-center mb-8">Track Order</h1>
      <form onSubmit={handleTrack} className="max-w-md mx-auto flex gap-2">
        <input type="text" placeholder="Order Number" className="flex-1 border rounded p-2" value={orderNum} onChange={e => setOrderNum(e.target.value)} />
        <button type="submit" className="btn-primary"><Search /></button>
      </form>
      {tracking && (
        <div className="max-w-md mx-auto mt-8 bg-gray-50 p-6 rounded">
          <h2 className="font-bold mb-2">Status: {tracking.status}</h2>
          <p>Estimated Delivery: {tracking.date}</p>
        </div>
      )}
    </div>
  );
};
export default TrackOrder;
`);

console.log('\n✅ All files created!');
console.log('\n📦 Installing dependencies...');

try {
  execSync('npm install --silent', { stdio: 'inherit', cwd: projectDir });
  console.log('✅ Dependencies installed');
  
  console.log('\n🔨 Building...');
  execSync('npm run build', { stdio: 'inherit', cwd: projectDir });
  console.log('✅ Build complete');
  
  console.log('\n📦 Creating deployment zip...');
  
  const archiver = require('archiver');
  const output = fs.createWriteStream('../rosa-store-deploy.zip');
  const archive = archiver('zip', { zlib: { level: 9 } });
  
  output.on('close', function() {
    const size = (archive.pointer() / 1024 / 1024).toFixed(2);
    console.log(`\n✅ SUCCESS! Created rosa-store-deploy.zip (${size} MB)`);
    console.log('\n📋 DEPLOY TO HOSTINGER:');
    console.log('1. Upload rosa-store-deploy.zip');
    console.log('2. Extract in Node.js app directory');
    console.log('3. Set Node.js version 18+, entry: server.js');
    console.log('4. Run: npm install');
    console.log('5. Start the app');
    console.log('\n🌐 Website will be live at https://rosastore.ma\n');
    process.exit(0);
  });
  
  archive.on('error', function(err) {
    console.error('Archive error:', err);
    process.exit(1);
  });
  
  archive.pipe(output);
  archive.directory(projectDir, false);
  archive.finalize();
  
} catch (error) {
  console.log('\n⚠️  Build had issues, but files are ready.');
  console.log('Manually run: cd rosa-store-hostinger && npm install && npm run build');
  console.log('Then zip and upload to Hostinger');
  process.exit(0);
}
