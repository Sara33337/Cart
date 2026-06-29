import 'package:cart/core/colors/AppColors.dart';
import 'package:cart/features/cart/domain/entities/cart.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:cart/features/cart/presentation/widgets/Product.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CartList extends StatelessWidget {
  final Carts cart;
  final Function(CartProducts) onProductAddedOrRemoved;
  final bool expanded;

  const CartList({
    super.key,
    required this.cart,
    required this.onProductAddedOrRemoved,
    required this.expanded,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.r),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          color: AppColors.primaryColor,
        ),
        child: ExpansionTile(
          showTrailingIcon: true,
          shape: RoundedRectangleBorder(
            side: BorderSide.none,
            borderRadius: BorderRadius.circular(18.r),
          ),
          collapsedShape: RoundedRectangleBorder(
            side: BorderSide.none,
            borderRadius: BorderRadius.circular(18.r),
          ),
          minTileHeight: 50.h,
          title: Text(
            'Cart ${cart.cartId}',
            style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
          ),
          trailing:  Icon(Icons.arrow_drop_down_rounded, size: 24.r),
          initiallyExpanded: expanded,
          children: [
            Column(
              children: cart.products.map((singleProduct) {
                return ProductItem(
                  product: singleProduct,
                  onTapAction: onProductAddedOrRemoved,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
