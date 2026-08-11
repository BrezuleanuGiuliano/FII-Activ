import type { ProductDto } from '../api/types';

const CART_KEY = 'sportshop.cart';

export type CartItem = {
  productId: number;
  name: string;
  brand: string;
  categoryName: string;
  price: number;
  quantity: number;
};

function readCart(): CartItem[] {
  try {
    const raw = localStorage.getItem(CART_KEY);
    return raw ? JSON.parse(raw) as CartItem[] : [];
  } catch {
    return [];
  }
}

function writeCart(items: CartItem[]) {
  localStorage.setItem(CART_KEY, JSON.stringify(items));
  window.dispatchEvent(new Event('sportshop-cart-change'));
}

export function getCartItems(): CartItem[] {
  return readCart();
}

export function getCartCount(): number {
  return readCart().reduce((total, item) => total + item.quantity, 0);
}

export function addToCart(product: ProductDto, quantity = 1) {
  const items = readCart();
  const existing = items.find((item) => item.productId === product.productId);

  if (existing) {
    existing.quantity += quantity;
  } else {
    items.push({
      productId: product.productId,
      name: product.name,
      brand: product.brand,
      categoryName: product.categoryName,
      price: Number(product.price),
      quantity
    });
  }

  writeCart(items);
}

export function updateCartQuantity(productId: number, quantity: number) {
  const next = readCart()
    .map((item) => item.productId === productId ? { ...item, quantity } : item)
    .filter((item) => item.quantity > 0);
  writeCart(next);
}

export function removeFromCart(productId: number) {
  writeCart(readCart().filter((item) => item.productId !== productId));
}

export function clearCart() {
  writeCart([]);
}
