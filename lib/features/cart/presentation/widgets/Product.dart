import 'package:cart/core/colors/AppColors.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:cart/features/cart/presentation/bloc/add_delete_product/add_delete_product_cubit.dart';
import 'package:cart/features/cart/presentation/widgets/AddRemoveButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 13.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Column(
           crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 55.r,
                height: 55.r,
                decoration:  BoxDecoration(shape: BoxShape.circle , color:AppColors.grayColor),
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
              Text(
                product.productTitle,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),

          BlocBuilder<AddDeleteProductCubit, AddDeleteProductState>(
            builder: (context, state) {
              final isRemoveMode = context
                  .read<AddDeleteProductCubit>()
                  .isProductAdded(product.productId);

              return Button(
                product: product,
                isRemoveMode: isRemoveMode,
                onTapAction: (selectedProduct) {
                  context.read<AddDeleteProductCubit>().toggleProduct(
                    selectedProduct,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
    
  }
}
