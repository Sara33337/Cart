import 'package:cart/features/cart/logic/cart_cubit.dart';
import 'package:cart/features/cart/logic/cart_states.dart';
import 'package:cart/features/cart/presentation/components/AddedProduct.dart';
import 'package:cart/features/cart/presentation/components/CartList.dart';
import 'package:cart/features/cart/presentation/components/SearchBar.dart';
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
    final cubitState = context.read<CartCubit>().state;
    
    if (cubitState is CartLoaded) {
      if (cubitState.isLoadingMore) return;

      if (_scrollController.position.pixels > 100 &&
          _scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 80) {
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
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is CartError) {
              return Center(
                child: Text(
                  state.errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            if (state is CartLoaded) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (state.addedProducts.isNotEmpty) ...[
                      SizedBox(
                        height: 100.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.addedProducts.length,
                          itemBuilder: (context, index) {
                            final product = state.addedProducts[index];
                            return Padding(
                              padding: EdgeInsets.only(right: 16.w),
                              child: AddedProduct(product: product),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 10.h),
                    ],
                    CustomSearchBar(
                      onChanged: (value) {
                        context.read<CartCubit>().filterCarts(value);
                      },
                    ),
                    SizedBox(height: 15.h),
                    Text(
                      state.searchQuery.isEmpty
                          ? "Add products here ...."
                          : "Search Results",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10.h),

                Expanded(
                  child: state.filteredCarts.isEmpty
                      ? const Center(
                          child: Text("No items match your search"),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          itemCount:
                              state.filteredCarts.length +
                              (state.isLoadingMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == state.filteredCarts.length) {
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
                              cart: state.filteredCarts[index],
                              onProductAddedOrRemoved: (product) {
                                context
                                    .read<CartCubit>()
                                    .toggleProductStatus(product);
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