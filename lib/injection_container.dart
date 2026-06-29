import 'package:cart/core/network/network_info.dart';
import 'package:cart/features/cart/data/data_sources/cart_local_data_source.dart';
import 'package:cart/features/cart/data/data_sources/cart_remaote_data_source.dart'; // Note: you have a typo in your filename 'remaote'
import 'package:cart/features/cart/data/repo/carts_rep_impl.dart';
import 'package:cart/features/cart/presentation/bloc/add_delete_product/add_delete_product_cubit.dart';
import 'package:cart/features/cart/domain/repo/cart_repository.dart';
import 'package:cart/features/cart/domain/usecases/get_carts.dart';
import 'package:cart/features/cart/presentation/bloc/cart/cart_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart'; 

final sl = GetIt.instance;

Future<void> init() async{
  //cubit
  sl.registerFactory(()=>CartCubit(sl()));
  sl.registerFactory(()=>AddDeleteProductCubit());

  //usecases
  sl.registerLazySingleton(() => GetCartsUseCase(repo: sl()));

  //Repository
  sl.registerLazySingleton<CartRepository>(() => CartRepositoryImpl(
    remoteDataSource: sl(), 
    localDataSource: sl(), 
    networkInfo: sl()
  ));

  //network
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(internetConnection: sl()));

  //data sources (ADDED MISSING INTERFACES)
  sl.registerLazySingleton<CartRemoteDataSource>(() => CartRemoteDataSourceImpl(dio: sl()));
  sl.registerLazySingleton<CartLocalDataSource>(() => CartLocalDataSourceImpl(sharedPreferences: sl()));

  // external
 
  sl.registerLazySingleton(() => InternetConnectionChecker.instance);

  
  // ADDED MISSING DIO REGISTRATION
  sl.registerLazySingleton(() => Dio()); 
  
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}