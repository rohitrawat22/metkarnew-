/// Model representing a product item in the MetKart Vendor Inventory.
class InventoryProduct {
  final String id;
  String title;
  String description;
  String stockText;
  int stockQuantity;
  double price;
  String imagePath;
  String category;
  String sku;

  InventoryProduct({
    required this.id,
    required this.title,
    required this.description,
    required this.stockText,
    required this.stockQuantity,
    required this.price,
    required this.imagePath,
    required this.category,
    this.sku = '',
  });
}
