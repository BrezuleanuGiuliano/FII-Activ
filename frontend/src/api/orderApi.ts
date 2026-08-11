import { http, userParams } from './http';
import type { CreateOrderRequest, OrderDto } from './types';

export async function placeOrderFromPackage(packageId: number): Promise<OrderDto> {
  const { data } = await http.post<OrderDto>(`/orders/from-package/${packageId}`, null, { params: userParams() });
  return data;
}

export async function placeOrderFromCart(request: CreateOrderRequest): Promise<OrderDto> {
  const { data } = await http.post<OrderDto>('/orders', request, { params: userParams() });
  return data;
}

export async function getMyOrders(): Promise<OrderDto[]> {
  const { data } = await http.get<OrderDto[]>('/orders/my', { params: userParams() });
  return data;
}
