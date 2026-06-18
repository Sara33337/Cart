import 'package:cart/features/cart/data/services/getCarts.dart';
import 'package:cart/features/cart/logic/cart_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/CartModel.dart';

class CartCubit extends Cubit<CartState> {
  final CartApiService _apiService;
  
  List<CartModel> _allCarts = [];
  final List<CartProducts> _addedProducts = [];
  String _currentSearchQuery = '';

  final int _limit = 20; 
  final int _nextPageLimit = 10; 
  int _currentSkip = 0; 
  int _totalCartsCount = 0; 
  bool _isFetchingNextPage = false; 

  CartCubit(this._apiService) : super(CartInitial());
  Future<void> fetchCarts() async {
    _currentSkip = 0; 
    _allCarts.clear();
    emit(CartLoading());

    try {
      // الـ skip هنا قيمته 0، السيرفر هيرجع العناصر من 1 إلى 20
      final response = await _apiService.getCarts(limit: _limit, skip: _currentSkip);
      _allCarts = response.carts;
      _totalCartsCount = response.total; 

      _emitSuccessState();
    } catch (e) {
      emit(CartError(errorMessage: e.toString().replaceAll("Exception: ", "")));
    }
  }

  Future<void> fetchNextPage() async {
    if (_currentSearchQuery.isNotEmpty || _isFetchingNextPage || _allCarts.length >= _totalCartsCount) {
      return;
    }

    _isFetchingNextPage = true;
    
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      emit(CartLoaded(
        carts: currentState.carts,
        filteredCarts: currentState.filteredCarts,
        addedProducts: currentState.addedProducts,
        searchQuery: currentState.searchQuery,
        isLoadingMore: true, 
      ));
    }

    try {
      if (_currentSkip == 0) {
        _currentSkip = _limit; 
      } else {
        _currentSkip += _nextPageLimit;
      }

      final response = await _apiService.getCarts(limit: _nextPageLimit, skip: _currentSkip);
    
      _allCarts.addAll(response.carts);

      _isFetchingNextPage = false;
      _emitSuccessState();
    } catch (e) {
      _isFetchingNextPage = false;
      _emitSuccessState();
    }
  }

  void toggleProductStatus(CartProducts product) {
    if (state is CartLoaded) {
      if (product.status == 'Add') {
        product.status = 'Remove';
        if (!_addedProducts.any((item) => item.productId == product.productId)) {
          _addedProducts.add(product);
        }
      } else {
        product.status = 'Add';
        _addedProducts.removeWhere((item) => item.productId == product.productId);
      }
      _emitSuccessState();
    }
  }

  void filterCarts(String query) {
    _currentSearchQuery = query;
    _emitSuccessState();
  }

  void _emitSuccessState() {
    List<CartModel> filtered;

    if (_currentSearchQuery.isEmpty) {
      filtered = _allCarts;
    } else {
      filtered = _allCarts.map((cart) {
        final matchingProducts = cart.products.where((product) {
          return product.productTitle.toLowerCase().contains(_currentSearchQuery.toLowerCase());
        }).toList();
        return CartModel(cartId: cart.cartId, products: matchingProducts);
      }).where((cart) => cart.products.isNotEmpty).toList();
    }

    emit(CartLoaded(
      carts: _allCarts,
      filteredCarts: filtered,
      addedProducts: List.from(_addedProducts),
      searchQuery: _currentSearchQuery,
      isLoadingMore: false, 
    ));
  }
}