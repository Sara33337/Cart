import 'package:cart/features/cart/data/services/getCarts.dart';
import 'package:cart/features/cart/logic/cart_cubit.dart';
import 'package:cart/features/cart/presentation/views/CartScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      autoRebuild: false,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Cart app',

          home: BlocProvider(
            create: (context) => CartCubit(CartApiService())..fetchCarts(),
            child: const CartScreen(),
          ),
        );
      },
    );
  }
}
