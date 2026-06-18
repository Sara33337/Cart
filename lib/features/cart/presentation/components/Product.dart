
import 'package:cart/features/cart/data/models/CartModel.dart';
import 'package:cart/features/cart/presentation/components/AddRemoveButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class ProductItem extends StatelessWidget {
  final CartProducts product;
  final Function(CartProducts) onTapAction;

  const ProductItem({
    super.key,
    required this.product,
    required this.onTapAction,
  });

  @override
  Widget build(BuildContext context) {
    final isRemoveMode = product.status == 'Remove';
    return ListTile(
      title: Text(product.productTitle, style: TextStyle(fontSize: 14.sp)),
      leading: Container(
        width: 50.r,
        height: 50.r,
        decoration: BoxDecoration(shape: BoxShape.circle),
        child: ClipOval(
          child: Image.network(
            product.thumbnail,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.error, size: 24.r);
            },
          ),
        ),
      ),
      trailing: Button(onTapAction: onTapAction, product: product, isRemoveMode: isRemoveMode),
    );
  }
}

