import 'package:cart/features/cart/presentation/bloc/add_delete_product/add_delete_product_cubit.dart';
import 'package:cart/features/cart/presentation/bloc/cart/cart_cubit.dart';
import 'package:cart/features/cart/presentation/pages/CartScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<CartCubit>()..fetchCarts()),
        BlocProvider(create: (_) => di.sl<AddDeleteProductCubit>()),
      ],
      child: ScreenUtilPlusInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        autoRebuild: false,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Cart app',

            home: const CartScreen(),
          );
        },
      ),
    );
  }
}
