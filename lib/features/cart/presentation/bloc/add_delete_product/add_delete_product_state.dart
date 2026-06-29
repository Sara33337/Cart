part of 'add_delete_product_cubit.dart';

class AddDeleteProductState extends Equatable {
  final List<CartProducts> addedProducts;
  const AddDeleteProductState({this.addedProducts = const []});

  @override
  List<Object> get props => [addedProducts];
}


