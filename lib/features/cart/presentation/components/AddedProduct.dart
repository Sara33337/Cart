import 'package:cart/features/cart/data/models/CartModel.dart';
import 'package:cart/features/cart/logic/cart_cubit.dart';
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
              backgroundColor: Colors.grey[200],
              backgroundImage: NetworkImage(product.thumbnail),
            ),
            SizedBox(height: 4.h),
            Text(
              "Price: ${product.price.toInt()}\$",
              style: TextStyle(fontSize: 12.sp, color: Colors.grey[700]),
            ),
          ],
        ),
            
        Positioned(
          right: 0,
          top: 0,
          child: GestureDetector(
            onTap: () {
              context.read<CartCubit>().toggleProductStatus(product);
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