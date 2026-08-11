export interface ApiError {
  code: string;
  message: string;
  timestamp: string;
  path?: string;
}

export interface RegisterRequest { email: string; password: string; fullName: string; }
export interface LoginRequest { email: string; password: string; }
export interface UserDto { userId: number; email: string; fullName: string; role: string; status: string; createdAt: string; }

export interface ProfileDto {
  profileId: number; userId: number; email: string; fullName: string; firstName: string; lastName: string;
  birthDate?: string | null; gender?: string | null; heightCm?: number | null; weightKg?: number | null;
  city?: string | null; phone?: string | null; occupation?: string | null; updatedAt: string;
}
export interface ProfileUpdateRequest {
  birthDate?: string | null; gender?: string | null; heightCm?: number | null;
  weightKg?: number | null; city?: string | null; phone?: string | null; occupation?: string | null;
}

export interface QuestionOptionDto { optionId: number; optionCode: string; optionLabel: string; numericValue?: number | null; displayOrder: number; }
export interface QuestionDto { questionId: number; dimensionCode: string; questionText: string; required: boolean; displayOrder: number; options: QuestionOptionDto[]; }
export interface AnswerRequest { questionId: number; optionId: number; }
export interface QuestionnaireCreateRequest { estimatedBudget: number; answers: AnswerRequest[]; }
export interface QuestionnaireDto {
  questionnaireId: number; userId: number; status: string; calculatedLevel?: string | null;
  estimatedBudget: number; submittedAt?: string | null; createdAt: string;
}

export interface SportRecommendationDto {
  recommendationId: number; questionnaireId: number; sportId: number; sportName: string; description: string;
  compatibilityScore: number; rankPosition: number; explanation: string; generatedAt: string;
}
export interface GeneratePackageRequest { questionnaireId: number; sportId: number; }

export interface PackageItemDto {
  packageItemId: number; productId: number; productName: string; categoryName: string;
  quantity: number; unitPrice: number; mandatory: boolean;
}
export interface EquipmentPackageDto {
  packageId: number; userId: number; questionnaireId: number; sportId: number; sportName: string;
  userLevel: string; totalPrice: number; budgetFitScore: number; createdAt: string; items: PackageItemDto[];
}

export interface ProductDto {
  productId: number; categoryId: number; categoryName: string; name: string; brand: string;
  description?: string | null; price: number; levelTarget: string; active: boolean; createdAt: string;
}
export interface ProductCategoryDto { categoryId: number; name: string; parentCategoryId?: number | null; }
export interface ProductCreateRequest {
  categoryId: number; name: string; brand: string; description?: string; price: number; levelTarget: string; active: boolean;
}
export type ProductUpdateRequest = ProductCreateRequest;
export interface InventoryDto { inventoryId: number; productId: number; productName: string; quantity: number; minQuantity: number; updatedAt: string; }
export interface InventoryUpdateRequest { quantity: number; minQuantity: number; }

export interface OrderItemDto { orderItemId: number; productId: number; productName: string; quantity: number; unitPrice: number; }
export interface OrderDto { orderId: number; userId: number; packageId?: number | null; status: string; totalAmount: number; createdAt: string; items: OrderItemDto[]; }
export interface OrderItemRequest { productId: number; quantity: number; }
export interface CreateOrderRequest { items: OrderItemRequest[]; }

export interface TopSportReportDto { sportId: number; sportName: string; recommendationCount: number; averageScore: number; }
export interface RevenueBySportReportDto { sportId: number; sportName: string; totalRevenue: number; orderCount: number; }
export interface UserLevelDistributionDto { calculatedLevel: string; questionnaireCount: number; userCount: number; }
export interface LowStockProductDto { productId: number; productName: string; categoryName: string; quantity: number; minQuantity: number; updatedAt: string; }
export interface BudgetVsOrderValueDto { averageDeclaredBudget: number; averageOrderValue: number; averageDifference: number; questionnaireCount: number; orderCount: number; }
export interface RecommendationConversionDto {
  sportId: number; sportName: string; recommendationCount: number; generatedPackageCount: number; orderCount: number; conversionPercent: number;
}
