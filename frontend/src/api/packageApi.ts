import { http, userParams } from './http';
import type { EquipmentPackageDto, GeneratePackageRequest } from './types';

export async function generatePackage(request: GeneratePackageRequest): Promise<EquipmentPackageDto> {
  const { data } = await http.post<EquipmentPackageDto>('/packages/generate', request, { params: userParams() });
  return data;
}

export async function getPackage(packageId: number): Promise<EquipmentPackageDto> {
  const { data } = await http.get<EquipmentPackageDto>(`/packages/${packageId}`, { params: userParams() });
  return data;
}
