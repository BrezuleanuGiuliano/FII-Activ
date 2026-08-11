import type { SyntheticEvent } from 'react';

const DEFAULT_PRODUCT_IMAGE = '/product-images/default-sport-product.svg';
const CATEGORY_IMAGE_BASE = '/product-images/categories';

type ProductLike = {
  name?: unknown;
  category?: unknown;
  categoryName?: unknown;
  brand?: unknown;
  productName?: unknown;
};

const imageRules = [
  { slug: 'running-shoes', keywords: ['pantofi', 'alergare', 'running', 'shoes'] },
  { slug: 'swimming-gear', keywords: ['inot', 'swimming', 'ochelari'] },
  { slug: 'dumbbells', keywords: ['gantere', 'gantera', 'dumbbell', 'fitness'] },
  { slug: 'tennis-racket', keywords: ['tenis', 'racheta'] },
  { slug: 'basketball-ball', keywords: ['baschet', 'basketball'] },
  { slug: 'football-ball', keywords: ['fotbal', 'football'] },
  { slug: 'yoga-mat', keywords: ['yoga', 'pilates'] },
  { slug: 'cycling-helmet', keywords: ['cycling', 'ciclism', 'casca'] },
  { slug: 'sports-bottle', keywords: ['bidon', 'sticla', 'bottle'] },
  { slug: 'fitness-gloves', keywords: ['manusi', 'gloves'] },
  { slug: 'hiking-backpack', keywords: ['hiking', 'drumetie', 'rucsac', 'backpack'] },
  { slug: 'training-shirt', keywords: ['tricou', 'shirt'] },
  { slug: 'badminton-racket', keywords: ['badminton'] },
  { slug: 'boxing-gloves', keywords: ['box', 'boxing'] },
  { slug: 'resistance-bands', keywords: ['benzi', 'resistance'] },
  { slug: 'volleyball-ball', keywords: ['volei', 'volleyball'] },
  { slug: 'sports-bag', keywords: ['geanta', 'bag'] }
];

const categoryImageRules = [
  { slug: 'incaltaminte', keywords: ['incaltaminte', 'shoes', 'pantofi', 'alergare'] },
  { slug: 'imbracaminte', keywords: ['imbracaminte', 'apparel', 'tricou', 'colanti', 'sort', 'hanorac'] },
  { slug: 'mingi', keywords: ['mingi', 'ball', 'baschet', 'fotbal', 'volei'] },
  { slug: 'rachete', keywords: ['rachete', 'racket', 'tenis', 'badminton', 'racheta'] },
  { slug: 'saltele', keywords: ['saltele', 'mat', 'yoga', 'pilates', 'saltea'] },
  { slug: 'gantere', keywords: ['gantere', 'dumbbell', 'greutati', 'fitness'] },
  { slug: 'benzi-elastice', keywords: ['benzi elastice', 'resistance', 'band', 'benzi'] },
  { slug: 'echipament-inot', keywords: ['echipament inot', 'swim', 'inot', 'ochelari'] },
  { slug: 'accesorii-cycling', keywords: ['accesorii cycling', 'cycling', 'ciclism', 'casca bicicleta'] },
  { slug: 'rucsac', keywords: ['rucsac', 'backpack', 'hiking', 'drumetie'] },
  { slug: 'manusi', keywords: ['manusi', 'gloves', 'box'] },
  { slug: 'protectii', keywords: ['protectii', 'protection', 'suport', 'genunchiera'] },
  { slug: 'hidratare', keywords: ['hidratare', 'bottle', 'bidon', 'sticla'] },
  { slug: 'monitorizare', keywords: ['monitorizare', 'tracker', 'ceas', 'bratara'] },
  { slug: 'recuperare', keywords: ['recuperare', 'foam roller', 'masaj'] }
];

const photoSlugs = new Set([
  'running-shoes',
  'dumbbells',
  'tennis-racket',
  'basketball-ball',
  'football-ball',
  'yoga-mat',
  'cycling-helmet',
  'sports-bottle',
  'hiking-backpack',
  'boxing-gloves'
]);

const categoryRules = [
  { slug: 'category-running', label: 'Alergare', keywords: ['alergare', 'running', 'pantofi'] },
  { slug: 'category-fitness', label: 'Fitness', keywords: ['fitness', 'gantere', 'manusi', 'benzi'] },
  { slug: 'category-team-sports', label: 'Sporturi de echipa', keywords: ['baschet', 'fotbal', 'volei', 'basketball', 'football', 'volleyball'] },
  { slug: 'category-rackets', label: 'Rachete', keywords: ['tenis', 'badminton', 'racheta'] },
  { slug: 'category-wellness', label: 'Yoga si wellness', keywords: ['yoga', 'pilates', 'saltea'] },
  { slug: 'category-outdoor', label: 'Outdoor', keywords: ['hiking', 'drumetie', 'rucsac', 'cycling', 'ciclism'] }
];

const categoryPhotoSlugs = new Set(categoryRules.map((rule) => rule.slug));

function normalize(value: unknown): string {
  return String(value ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase();
}

function findCategoryImage(value: unknown): string | null {
  const searchable = normalize(value);
  const match = categoryImageRules.find((rule) => rule.keywords.some((keyword) => searchable.includes(normalize(keyword))));
  return match ? `${CATEGORY_IMAGE_BASE}/${match.slug}.png` : null;
}

export function getProductImage(product: unknown): string {
  const item = product as ProductLike;
  const categoryImage = findCategoryImage([item.category, item.categoryName].join(' '));

  if (categoryImage) {
    return categoryImage;
  }

  const searchable = normalize([item.name, item.productName, item.category, item.categoryName, item.brand].join(' '));
  const match = imageRules.find((rule) => rule.keywords.some((keyword) => searchable.includes(normalize(keyword))));

  if (!match) {
    return DEFAULT_PRODUCT_IMAGE;
  }

  if (photoSlugs.has(match.slug)) {
    return `/product-images/photos/${match.slug}.jpg`;
  }

  return `/product-images/${match.slug}.svg`;
}

export function getCategoryImage(value: unknown): string {
  const categoryImage = findCategoryImage(value);

  if (categoryImage) {
    return categoryImage;
  }

  const searchable = normalize(value);
  const match = categoryRules.find((rule) => rule.keywords.some((keyword) => searchable.includes(normalize(keyword))));

  if (!match) {
    return DEFAULT_PRODUCT_IMAGE;
  }

  if (categoryPhotoSlugs.has(match.slug)) {
    return `/product-images/photos/${match.slug}.jpg`;
  }

  return `/product-images/${match.slug}.svg`;
}

export function getFeaturedCategories() {
  return [
    { slug: 'incaltaminte', label: 'Incaltaminte', image: `${CATEGORY_IMAGE_BASE}/incaltaminte.png` },
    { slug: 'gantere', label: 'Gantere', image: `${CATEGORY_IMAGE_BASE}/gantere.png` },
    { slug: 'mingi', label: 'Mingi', image: `${CATEGORY_IMAGE_BASE}/mingi.png` },
    { slug: 'rachete', label: 'Rachete', image: `${CATEGORY_IMAGE_BASE}/rachete.png` },
    { slug: 'saltele', label: 'Saltele', image: `${CATEGORY_IMAGE_BASE}/saltele.png` },
    { slug: 'hidratare', label: 'Hidratare', image: `${CATEGORY_IMAGE_BASE}/hidratare.png` }
  ];
}

export function handleProductImageError(event: SyntheticEvent<HTMLImageElement>) {
  const url = new URL(event.currentTarget.src);
  if (url.pathname.endsWith(DEFAULT_PRODUCT_IMAGE)) return;
  if (url.pathname.includes('/product-images/categories/')) {
    event.currentTarget.src = DEFAULT_PRODUCT_IMAGE;
    return;
  }
  if (url.pathname.includes('/product-images/photos/')) {
    event.currentTarget.src = url.pathname.replace('/product-images/photos/', '/product-images/').replace(/\.jpg$/, '.svg');
    return;
  }
  event.currentTarget.src = DEFAULT_PRODUCT_IMAGE;
}
