import { NavLink, useNavigate } from 'react-router-dom';
import { BarChart3, ClipboardList, Dumbbell, LayoutDashboard, LogOut, Package, ShoppingCart, ShoppingBag, UserRound, Warehouse } from 'lucide-react';
import { getCurrentUserId, getCurrentUserName, getCurrentUserRole, isAdmin, logout as clearCurrentUser } from '../utils/auth';

export function Navbar() {
  const navigate = useNavigate();
  const userId = getCurrentUserId();
  const fullName = getCurrentUserName();
  const role = getCurrentUserRole();
  const admin = isAdmin();

  function logout() {
    clearCurrentUser();
    navigate('/login');
  }

  return (
    <nav className="app-nav">
      <NavLink className="brand-link" to="/dashboard" aria-label="Fii Activ"><span className="brand-mark"><img src="/brand/fii-activ-logo.png" alt="Fii Activ" /></span></NavLink>
      <NavLink to="/dashboard"><LayoutDashboard size={18} /> Dashboard</NavLink>
      {!admin && <NavLink className="nav-cta" to="/questionnaire"><ClipboardList size={18} /> Chestionar</NavLink>}
      <NavLink to="/products"><Dumbbell size={18} /> Produse</NavLink>
      {!admin && <NavLink to="/cart"><ShoppingBag size={18} /> Cos</NavLink>}
      {!admin && <NavLink to="/orders"><ShoppingCart size={18} /> Comenzi</NavLink>}
      {!admin && <NavLink to="/profile"><UserRound size={18} /> Profil</NavLink>}
      {admin && <NavLink to="/admin/products"><Package size={18} /> Admin Produse</NavLink>}
      {admin && <NavLink to="/admin/inventory"><Warehouse size={18} /> Admin Stocuri</NavLink>}
      {admin && <NavLink to="/admin/orders"><ShoppingCart size={18} /> Admin Comenzi</NavLink>}
      {admin && <NavLink to="/admin/reports"><BarChart3 size={18} /> Admin Rapoarte</NavLink>}
      <div className="nav-user">
        {userId ? <span>{fullName || 'User'} #{userId} <b>{role}</b></span> : <NavLink to="/login">Login</NavLink>}
        {userId && <button className="icon-button" onClick={logout} title="Logout"><LogOut size={16} /></button>}
      </div>
    </nav>
  );
}
