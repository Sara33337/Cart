import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:cart/features/cart/presentation/bloc/add_delete_product/add_delete_product_cubit.dart';
import 'package:cart/features/cart/presentation/bloc/cart/cart_cubit.dart';
import 'package:cart/features/cart/presentation/widgets/AddedProduct.dart';
import 'package:cart/features/cart/presentation/widgets/CartList.dart';
import 'package:cart/features/cart/presentation/widgets/SearchBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final cartState = context.read<CartCubit>().state;

    if (cartState is CartLoaded) {
      if (cartState.isLoadingMore) return;

      if (_scrollController.position.pixels > 100 &&
          _scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 80) {
        context.read<CartCubit>().fetchNextPage();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, cartState) {
            if (cartState is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (cartState is CartError) {
              return Center(
                child: Text(
                  cartState.errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            if (cartState is CartLoaded) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<AddDeleteProductCubit, AddDeleteProductState>(
                      builder: (context, addDeleteState) {
                        final addedProducts = addDeleteState.addedProducts;

                        if (addedProducts.isNotEmpty) {
                          return Column(
                            children: [
                              SizedBox(
                                height: 80.h,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: addedProducts.length,
                                  itemBuilder: (context, index) {
                                    final product = addedProducts[index];
                                    return Padding(
                                      padding: EdgeInsets.only(right: 16.w),
                                      child: AddedProduct(product: product),
                                    );
                                  },
                                ),
                              ),
                              SizedBox(height: 10.h),
                            ],
                          );
                        }
                        return Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Center(
                            child: Text(
                              "Add products here ...",
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    CustomSearchBar(
                      onChanged: (value) {
                        context.read<CartCubit>().filterCarts(value);
                      },
                    ),

                    Expanded(
                      child: cartState.filteredCarts.isEmpty
                          ? const Center(
                              child: Text("No items match your search"),
                            )
                          : ListView.builder(
                              controller: _scrollController,
                              itemCount:
                                  cartState.filteredCarts.length +
                                  (cartState.isLoadingMore ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == cartState.filteredCarts.length) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 16.h,
                                    ),
                                    child: const Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }
                                return CartList(
                                  cart: cartState.filteredCarts[index],
                                  onProductAddedOrRemoved: (product) {
                                    // Trigger the separated cubit
                                    context
                                        .read<AddDeleteProductCubit>()
                                        .toggleProduct(product as CartProducts);
                                  },
                                  expanded: index == 0,
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
