import 'package:cart/core/colors/AppColors.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.onTapAction,
    required this.product,
    required this.isRemoveMode,
  });

  final Function(CartProducts) onTapAction;
  final CartProducts product;
  final bool isRemoveMode;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTapAction(product),
      child: Container(
        width: 60.w,
        height: 30.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13.r),
    
          color: isRemoveMode ? AppColors.removeColor : AppColors.addColor,
        ),
        child: Center(
          child: Text(
            isRemoveMode ? 'remove' : 'add',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: Colors.white,
              fontSize: 10.sp,
            ),
          ),
        ),
      ),
    );
  }
}
