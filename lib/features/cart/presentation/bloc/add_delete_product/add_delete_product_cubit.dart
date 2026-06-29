import 'package:bloc/bloc.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:equatable/equatable.dart';

part 'add_delete_product_state.dart';

class AddDeleteProductCubit extends Cubit<AddDeleteProductState> {
  AddDeleteProductCubit() : super(const AddDeleteProductState());

  void toggleProduct(CartProducts product) {
    final List<CartProducts> currentProducts = List.from(state.addedProducts);
    
    final bool isAlreadyAdded = currentProducts.any(
      (item) => item.productId == product.productId,
    );

    if (isAlreadyAdded) {
      currentProducts.removeWhere((item) => item.productId == product.productId);
    } else {
      currentProducts.add(product);
    }

    emit(AddDeleteProductState(addedProducts: currentProducts));
  }
  
  bool isProductAdded(int productId) {
    return state.addedProducts.any((item) => item.productId == productId);
  }
}
