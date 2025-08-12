// review_project2_shopping/lib/models/product.dart
enum category { ELECTRONICS, CLOTHING, HOME, BEAUTY, SPORTS, TOYS }

class product {
  // 필드 (nullable)
  String? productId;
  String? productName;
  String? imageUrl;
  int? price;
  int? stock;
  String? description;
  category? categoryType; // 카테고리 필드 추가

  product({
    required this.productId,
    required this.productName,
    required this.price,
    required this.stock,
    required this.description,
    required this.categoryType, // 생성자에 카테고리 추가/ 생성자에 카테고리 추가
    this.imageUrl,
  });

  // static getters
  String get getProductId => productId ?? '';
  String get getProductName => productName ?? '';
  int get getPrice => price ?? 0;
  int get getStock => stock ?? 0;
  String get getDescription => description ?? '';
  String get getImageUrl => imageUrl ?? '';
  category get getCategoryType => categoryType ?? category.ELECTRONICS;

  // 금액 계산 메서드
  int calculateTotalPrice(int quantity) {
    if (price == null) return 0;
    return price! * quantity;
  }

  // 재고 확인 메서드
  bool isInStock(int quantity) {
    if (stock == null) return false;
    return stock! >= quantity;
  }

  // 재고 감소 메서드
  void reduceStock(int quantity) {
    if (isInStock(quantity)) {
      stock = (stock ?? 0) - quantity;
    } else {
      throw Exception('재고가 부족합니다.');
    }
  }

  // 상품 정보 출력 메서드
  String displayProductInfo() {
    return '상품ID: ${getProductId}, 상품명: ${getProductName}, 가격: ${getPrice}, 재고: ${getStock}, 설명: ${getDescription}, 카테고리: ${getCategoryType.name}, 이미지URL: ${getImageUrl}';
  }

  // 상품 정보 업데이트 메서드
  void updateProductInfo({
    String? newId,
    String? newName,
    int? newPrice,
    int? newStock,
    String? newDescription,
    String? newImageUrl,
    category? newCategoryType,
  }) {
    if (newId != null) productId = newId;
    if (newName != null) productName = newName;
    if (newPrice != null) price = newPrice;
    if (newStock != null) stock = newStock;
    if (newDescription != null) description = newDescription;
    if (newImageUrl != null) imageUrl = newImageUrl;
    if (newCategoryType != null) categoryType = newCategoryType;
  }

  // 상품 삭제 메서드
  void deleteProduct() {
    productId = null;
    productName = null;
    price = null;
    stock = null;
    description = null;
    imageUrl = null;
    categoryType = null;
  }

  // 상품 비교 메서드
  bool isEqual(product other) {
    return getProductId == other.getProductId &&
        getProductName == other.getProductName &&
        getPrice == other.getPrice &&
        getStock == other.getStock &&
        getDescription == other.getDescription &&
        getImageUrl == other.getImageUrl &&
        getCategoryType == other.getCategoryType;
  }

  // 상품 아이디로 비교하는 메서드
  bool isSameId(product other) {
    return getProductId == other.getProductId;
  }

  // 상품 카테고리 설정 메서드
  void setCategory(category cat) {
    categoryType = cat;
  }
}
