import 'package:cart/core/errors/exceptions.dart';
import 'package:cart/core/network/api_constants.dart';
import 'package:cart/features/cart/data/models/cart_pagination.dart';
import 'package:dio/dio.dart';

abstract class CartRemoteDataSource {
  Future<CartPaginationModel> getCarts({required int skip, required int limit});
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final Dio dio;
  CartRemoteDataSourceImpl({required this.dio});
  @override
  Future<CartPaginationModel> getCarts({
    required int skip,
    required int limit,
  }) async {
    try {
      final response = await dio.get(
        ApiConstants.cartsEndpoint,
        queryParameters: {'limit': limit, 'skip': skip},
      );

      if (response.statusCode == 200) {
        return CartPaginationModel.fromJson(response.data);
      } else {
        throw ServerException(message: ' ${response.statusCode}');
      }
    } on DioException catch (e) {
      String errorMessage = 'Error fetching carts';
      if (e.response != null && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      }
      throw ServerException(message: errorMessage);
    } catch (e) {
      throw ServerException(message: 'An error occurred');
    }
  }
}
