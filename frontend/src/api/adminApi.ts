import { http } from './http';
import type {
  BudgetVsOrderValueDto, InventoryDto, InventoryUpdateRequest, LowStockProductDto,
  OrderDto, ProductCreateRequest, ProductDto, ProductUpdateRequest, RecommendationConversionDto,
  RevenueBySportReportDto, TopSportReportDto, UserLevelDistributionDto
} from './types';

export async function getAdminProducts() { return (await http.get<ProductDto[]>('/admin/products')).data; }
export async function createProduct(request: ProductCreateRequest) { return (await http.post<ProductDto>('/admin/products', request)).data; }
export async function updateProduct(id: number, request: ProductUpdateRequest) { return (await http.put<ProductDto>(`/admin/products/${id}`, request)).data; }
export async function getInventory() { return (await http.get<InventoryDto[]>('/admin/inventory')).data; }
export async function updateInventory(productId: number, request: InventoryUpdateRequest) { return (await http.put<InventoryDto>(`/admin/inventory/${productId}`, request)).data; }
export async function getAdminOrders() { return (await http.get<OrderDto[]>('/admin/orders')).data; }
export async function updateOrderStatus(orderId: number, status: string) {
  return (await http.put<OrderDto>(`/admin/orders/${orderId}/status`, null, { params: { status } })).data;
}
export async function getTopSports() { return (await http.get<TopSportReportDto[]>('/admin/reports/top-sports')).data; }
export async function getRevenueBySport() { return (await http.get<RevenueBySportReportDto[]>('/admin/reports/revenue-by-sport')).data; }
export async function getStockAlerts() { return (await http.get<LowStockProductDto[]>('/admin/reports/stock-alerts')).data; }
export async function getUserLevelDistribution() { return (await http.get<UserLevelDistributionDto[]>('/admin/reports/user-level-distribution')).data; }
export async function getBudgetVsOrderValue() { return (await http.get<BudgetVsOrderValueDto>('/admin/reports/budget-vs-order-value')).data; }
export async function getRecommendationConversion() { return (await http.get<RecommendationConversionDto[]>('/admin/reports/recommendation-conversion')).data; }
