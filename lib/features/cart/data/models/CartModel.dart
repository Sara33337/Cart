class CartResponse {
  final List<CartModel> carts;
  final int total; 

  CartResponse({required this.carts, required this.total});

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      total: json['total'] ?? 0,
      carts: (json['carts'] as List)
          .map((cartJson) => CartModel.fromJson(cartJson as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CartModel {
  final int cartId;
  final List<CartProducts> products;

  CartModel({required this.cartId, required this.products});

  factory CartModel.fromJson(Map<String, dynamic> jsonData) {
    var productsFromJson = jsonData['products'] as List;

    List<CartProducts> productList = productsFromJson.map((product) {
      return CartProducts.fromJson(product as Map<String, dynamic>);
    }).toList();

    return CartModel(
      cartId: jsonData['id'], 
      products: productList,
    );
  }
}

class CartProducts {
  final int productId;
  final String productTitle;
  final double price;
  final int quantity;
  final double total;
  final double discountPercentage;
  final double discountedTotal;
  final String thumbnail;
  String status;

  CartProducts({
    required this.productId,
    required this.productTitle,
    required this.price,
    required this.quantity,
    required this.total,
    required this.discountedTotal,
    required this.discountPercentage,
    required this.thumbnail,
    required this.status,
  });

  factory CartProducts.fromJson(Map<String, dynamic> jsonData) {
    return CartProducts(
      productId: jsonData['id'],
      productTitle: jsonData['title'],
      price: (jsonData['price'] as num).toDouble(),
      quantity: jsonData['quantity'],
      total: (jsonData['total'] as num).toDouble(),
      discountPercentage: (jsonData['discountPercentage'] as num).toDouble(),
      discountedTotal: (jsonData['discountedTotal'] as num).toDouble(),
      thumbnail: jsonData['thumbnail'] ?? 'https://via.placeholder.com/150', // حماية لو الصورة جت بـ null
      status: "Add", 
    );
  }
}