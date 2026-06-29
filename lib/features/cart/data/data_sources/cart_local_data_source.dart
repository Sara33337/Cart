import 'dart:convert';
import 'package:cart/features/cart/data/models/cart_pagination.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cart/core/errors/exceptions.dart';
import 'package:cart/features/cart/data/models/cart.dart';
import 'package:cart/features/cart/data/models/cart_product.dart';

const String CACHED_CART_KEY = 'CACHED_CART';

abstract class CartLocalDataSource {
  Future<CartPaginationModel> getCachedCarts(); 
  Future<Unit> cacheCarts({required CartPaginationModel carts});
  // Future<Unit> addToCart({required CartProductsModel product});
  // Future<Unit> removeFromCart({required int productId});
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final SharedPreferences sharedPreferences;

  CartLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<Unit> cacheCarts({required CartPaginationModel carts}) {
    sharedPreferences.setString(
      CACHED_CART_KEY,
      json.encode(carts.toJson()),
    );
    return Future.value(unit);
  }

  @override
  Future<CartPaginationModel> getCachedCarts() {
    final jsonString = sharedPreferences.getString(CACHED_CART_KEY);
    
    if (jsonString != null) {
      final Map<String, dynamic> decodedJson = json.decode(jsonString);
      return Future.value(CartPaginationModel.fromJson(decodedJson));
    } else {
      throw EmptyCacheException();
    }
  }

  // @override
  // Future<Unit> addToCart({required CartProductsModel product}) async {
  //   CartsModel currentCart;

  //   try {
  //     // نحاول جلب السلة الحالية
  //     currentCart = await getCachedCarts();
  //   } on EmptyCacheException {
  //     // إذا لم تكن هناك سلة (المستخدم يضيف لأول مرة)، ننشئ سلة جديدة فارغة
  //     currentCart = const CartsModel(cartId: 1, products: []);
  //   }

  //   // نأخذ نسخة قابلة للتعديل من قائمة المنتجات
  //   List<CartProductsModel> updatedProducts = 
  //       List<CartProductsModel>.from(currentCart.products);

  //   // نبحث: هل المنتج موجود مسبقاً في السلة؟
  //   final existingIndex = updatedProducts.indexWhere((p) => p.productId == product.productId);

  //   if (existingIndex >= 0) {
  //     // إذا كان موجوداً: نزيد الكمية ونعدل السعر الإجمالي للمنتج
  //     final existingProduct = updatedProducts[existingIndex];
  //     final newQuantity = existingProduct.quantity + product.quantity;
      
  //     updatedProducts[existingIndex] = CartProductsModel(
  //       productId: existingProduct.productId,
  //       productTitle: existingProduct.productTitle,
  //       price: existingProduct.price,
  //       quantity: newQuantity,
  //       total: existingProduct.price * newQuantity, // تحديث المجموع
  //       discountedTotal: existingProduct.discountedTotal, 
  //       discountPercentage: existingProduct.discountPercentage,
  //       thumbnail: existingProduct.thumbnail,
   
  //     );
  //   } else {
  //     // إذا لم يكن موجوداً: نضيفه كمنتج جديد
  //     updatedProducts.add(product);
  //   }

  //   // ننشئ السلة الجديدة بعد التحديث
  //   final updatedCart = CartsModel(
  //     cartId: currentCart.cartId,
  //     products: updatedProducts,
  //   );

  //   // نحفظها مرة أخرى في SharedPreferences
  //   await cacheCarts(cartsModel: updatedCart);
    
  //   return Future.value(unit);
  // }

  // @override
  // Future<Unit> removeFromCart({required int productId}) async {
  //   try {
  //     // نجلب السلة الحالية
  //     final currentCart = await getCachedCarts();

  //     // نأخذ نسخة من قائمة المنتجات
  //     List<CartProductsModel> updatedProducts = 
  //         List<CartProductsModel>.from(currentCart.products);

  //     // نحذف المنتج الذي يطابق الـ ID
  //     updatedProducts.removeWhere((product) => product.productId == productId);

  //     // ننشئ السلة الجديدة
  //     final updatedCart = CartsModel(
  //       cartId: currentCart.cartId,
  //       products: updatedProducts,
  //     );

  //     // نحفظ السلة بعد الحذف
  //     await cacheCarts(cartsModel: updatedCart);

  //     return Future.value(unit);
  //   } on EmptyCacheException {
  //     // إذا حاول الحذف والسلة أصلاً فارغة، لا نفعل شيئاً
  //     return Future.value(unit);
  //   }
  // }
}