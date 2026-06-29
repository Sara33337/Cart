import 'package:bloc/bloc.dart';
import 'package:cart/features/cart/domain/entities/cart.dart';
import 'package:cart/features/cart/domain/usecases/get_carts.dart';
import 'package:equatable/equatable.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartsUseCase _getCartsUseCase;

  List<Carts> _allCarts = [];
  String _currentSearchQuery = '';

  final int _limit = 20;
  final int _nextPageLimit = 10;
  int _currentSkip = 0;
  int _totalCartsCount = 0;
  bool _isFetchingNextPage = false;

  CartCubit(this._getCartsUseCase) : super(CartInitial());

  Future<void> fetchCarts() async {
    _currentSkip = 0;
    _allCarts.clear();
    emit(CartLoading());

    final result = await _getCartsUseCase(
      GetCartsParams(limit: _limit, skip: _currentSkip),
    );

    result.fold((failure) => emit(CartError(errorMessage: failure.message)), (
      paginatedResult,
    ) {
      _allCarts = paginatedResult.carts;
      _totalCartsCount = paginatedResult.total;
      _emitSuccessState();
    });
  }

  Future<void> fetchNextPage() async {
    if (_currentSearchQuery.isNotEmpty ||
        _isFetchingNextPage ||
        _allCarts.length >= _totalCartsCount) {
      return;
    }

    _isFetchingNextPage = true;

    if (state is CartLoaded) {
      emit((state as CartLoaded).copyWith(isLoadingMore: true));
    }

    _currentSkip = _currentSkip == 0 ? _limit : _currentSkip + _nextPageLimit;

    final result = await _getCartsUseCase(
      GetCartsParams(limit: _nextPageLimit, skip: _currentSkip),
    );

    result.fold(
      (failure) {
        _isFetchingNextPage = false;
        _emitSuccessState();
      },
      (paginatedResult) {
        _allCarts = [..._allCarts, ...paginatedResult.carts];
        _isFetchingNextPage = false;
        _emitSuccessState();
      },
    );
  }

  void filterCarts(String query) {
    _currentSearchQuery = query;
    _emitSuccessState();
  }

  void _emitSuccessState() {
    List<Carts> filtered = _currentSearchQuery.isEmpty
        ? _allCarts
        : _allCarts
              .map((cart) {
                final matchingProducts = cart.products.where((product) {
                  return product.productTitle.toLowerCase().contains(
                    _currentSearchQuery.toLowerCase(),
                  );
                }).toList();
                return cart.copyWith(products: matchingProducts);
              })
              .where((cart) => cart.products.isNotEmpty)
              .toList();

    emit(
      CartLoaded(
        carts: List.unmodifiable(_allCarts),
        filteredCarts: List.unmodifiable(filtered),
        searchQuery: _currentSearchQuery,
        isLoadingMore: false,
      ),
    );
  }
}
