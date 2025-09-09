import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';
import '../models/product.dart';

class CartViewModel {
  final CartBloc cartBloc;

  CartViewModel(this.cartBloc);

  void addToCart(Product product) {
    cartBloc.add(AddToCart(product));
  }

  void removeFromCart(Product product) {
    cartBloc.add(RemoveFromCart(product));
  }

  void clearCart() {
    cartBloc.add(ClearCart());
  }

  Stream<List<Product>> get cartItems async* {
    await for (final state in cartBloc.stream) {
      if (state is CartUpdated) {
        yield state.products;
      }
    }
  }
}
