import 'package:flutter_bloc/flutter_bloc.dart';
import '../modles/product_modle.dart';

class CartCubit extends Cubit<List<ProductModle>> {
  CartCubit() : super([]);

  void addProduct(ProductModle product) {
    final updatedList = List<ProductModle>.from(state);
    updatedList.add(product);
    emit(updatedList);
  }

  void removeProduct(ProductModle product) {
    final updatedList = List<ProductModle>.from(state);
    updatedList.remove(product);
    emit(updatedList);
  }

  bool isInCart(ProductModle product) {
    return state.contains(product);
  }

  void clearCart() {
    emit([]);
  }
}
