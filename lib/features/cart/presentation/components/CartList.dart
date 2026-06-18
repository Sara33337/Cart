import 'package:cart/core/colors/AppColors.dart';
import 'package:cart/features/cart/data/models/CartModel.dart';
import 'package:cart/features/cart/presentation/components/Product.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CartList extends StatelessWidget {
  final CartModel cart;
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
      padding: EdgeInsets.all(20.r), 
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: AppColors.primaryColor,
        ),
        child: ExpansionTile(
          title: Text(
            'Cart ${cart.cartId}',
            style: TextStyle(fontSize: 13.sp),
          ),
          trailing: Icon(Icons.arrow_drop_down, size: 24.r),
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

