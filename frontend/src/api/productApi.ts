import { http } from './http';
import type { ProductCategoryDto, ProductDto } from './types';

export async function getProducts(): Promise<ProductDto[]> {
  const { data } = await http.get<ProductDto[]>('/products');
  return data;
}

export async function getProduct(id: number): Promise<ProductDto> {
  const { data } = await http.get<ProductDto>(`/products/${id}`);
  return data;
}

export async function getProductCategories(): Promise<ProductCategoryDto[]> {
  const { data } = await http.get<ProductCategoryDto[]>('/products/categories');
  return data;
}
