import 'package:cart/core/errors/exceptions.dart';
import 'package:cart/core/errors/failure.dart';
import 'package:cart/core/network/network_info.dart';
import 'package:cart/features/cart/data/data_sources/cart_local_data_source.dart';
import 'package:cart/features/cart/data/data_sources/cart_remaote_data_source.dart';
import 'package:cart/features/cart/domain/entities/cart_pagination.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:cart/features/cart/domain/repo/cart_repository.dart';
import 'package:dartz/dartz.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;
  final CartRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CartRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });
  @override
  Future<Either<Failure, Unit>> addToCart({required CartProducts product}) {
    // TODO: implement addToCart
    throw UnimplementedError();
  }

@override
  Future<Either<Failure, CartPagination>> getCarts({required int skip, required int limit}) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCarts = await remoteDataSource.getCarts(skip: skip, limit: limit);
        return Right(remoteCarts);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } 
    else {
      try {
        final localCarts = await localDataSource.getCachedCarts();
        return Right(localCarts);
      } on EmptyCacheException catch (e) { 
        return Left(EmptyCacheFailure(message: 'لا توجد بيانات محفوظة مسبقاً'));
      } catch (e) {
        return Left(EmptyCacheFailure(message: e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, Unit>> removeFromCart({required int productId}) {
    // TODO: implement removeFromCart
    throw UnimplementedError();
  }
  
  @override
  Future<Either<Failure, CartPagination>> searchCart({required String query, required int skip, required int limit}) {
    // TODO: implement searchCart
    throw UnimplementedError();
  }

 
}