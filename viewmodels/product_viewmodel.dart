import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';
import '../models/product.dart';

class ProductViewModel {
  final ProductBloc productBloc;

  ProductViewModel(this.productBloc);

  void loadProducts() {
    productBloc.add(LoadProducts());
  }

  void searchProducts(String query) {
    productBloc.add(SearchProducts(query));
  }

  Stream<List<Product>> get products async* {
    await for (final state in productBloc.stream) {
      if (state is ProductLoaded) {
        yield state.products;
      }
    }
  }
}
