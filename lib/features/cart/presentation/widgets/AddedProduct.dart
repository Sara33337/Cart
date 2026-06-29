
import 'package:cart/core/colors/AppColors.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:cart/features/cart/presentation/bloc/add_delete_product/add_delete_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class AddedProduct extends StatelessWidget {
  const AddedProduct({
    super.key,
    required this.product,
  });

  final CartProducts product;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            CircleAvatar(
              radius: 28.r,
              backgroundColor: AppColors.grayColor,
              backgroundImage: NetworkImage(product.thumbnail),
            ),
            SizedBox(height: 5.h),
            Text(
              "Price: ${product.price.toInt()}\$",
              style: TextStyle(fontSize: 13.sp, color: Colors.black , fontWeight: FontWeight.w500),
            ),
          ],
        ),
            
        Positioned(
          right: 0,
          top: 0,
          child: GestureDetector(
            onTap: () {
              context.read<AddDeleteProductCubit>().toggleProduct(product);
            },
            child: CircleAvatar(
              radius: 8.r,
              backgroundColor: Colors.red,
              child: Icon(Icons.close, size: 10.r, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}