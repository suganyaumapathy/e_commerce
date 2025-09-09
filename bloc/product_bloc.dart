import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:suga_shopiee/models/product.dart';
import 'product_event.dart';
import 'product_state.dart';
import '../repository/product_repository.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;
  List<Product> _allProducts = [];

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<LoadProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        _allProducts = await repository.fetchProducts();
        emit(ProductLoaded(_allProducts));
      } catch (_) {
        emit(ProductError('Failed to load products'));
      }
    });

    on<SearchProducts>((event, emit) {
      final filtered = _allProducts.where((p) =>
          p.name.toLowerCase().contains(event.query.toLowerCase())).toList();
      emit(ProductLoaded(filtered));
    });
  }
}
