
import 'package:dio/dio.dart';
import '../models/CartModel.dart';

class CartApiService {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://dummyjson.com/carts';

  Future<CartResponse> getCarts({required int limit, required int skip}) async {
    try {
      final response = await _dio.get(_baseUrl,
      queryParameters: {
          'limit': limit,
          'skip': skip,
        },);

      if (response.statusCode == 200) {
        // final Map<String, dynamic> data = response.data;
        
        // final List<dynamic> cartsListJson = data['carts'];

        // List<CartModel> carts = cartsListJson.map((cartJson) {
        //   return CartModel.fromJson(cartJson as Map<String, dynamic>);
        // }).toList();

        // return carts;
        return CartResponse.fromJson(response.data);
      } else {
        throw Exception(' ${response.statusCode}');
      }
    } on DioException catch (e) {
      String errorMessage = 'Error fetching carts';
      if (e.response != null && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      }
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception(e);
    }
  }
}