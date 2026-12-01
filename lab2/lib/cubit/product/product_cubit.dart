import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab2/cubit/product/product_state.dart';
import 'package:lab2/data/repositories/product_not_found_exception.dart';
import 'package:lab2/data/repositories/store_repository.dart';

class ProductCubit extends Cubit<ProductState> {
  final StoreRepository _repository;
  final String productId;

  ProductCubit(this._repository, this.productId)
      : super(const ProductLoading());

  Future<void> loadProduct() async {
    emit(const ProductLoading());
    try {
      final product = await _repository.getProduct(productId);
      emit(ProductSuccess(
        product: product,
        selectedColorId: product.selectedColor,
        selectedSize: product.selectedSize,
        isFavorite: product.actions.isFavorite,
        descriptionExpanded: product.descriptionExpanded,
      ));
    } on ProductNotFoundException catch (e){
      emit(ProductError(e.toString(), canRetry: false));
    } catch (e) {
      emit(const ProductError('Something went wrong. Please try again.'));
    }
  }

  void selectColor(String colorId) {
    final current = state;
    if (current is ProductSuccess) {
      emit(current.copyWith(selectedColorId: colorId));
    }
  }

  void selectSize(String size) {
    final current = state;
    if (current is ProductSuccess &&
        current.product.sizeAvailability[size] == true) {
      emit(current.copyWith(selectedSize: size));
    }
  }

  void toggleFavorite() {
    final current = state;
    if (current is ProductSuccess) {
      emit(current.copyWith(isFavorite: !current.isFavorite));
    }
  }

  void toggleDescription() {
    final current = state;
    if (current is ProductSuccess) {
      emit(current.copyWith(descriptionExpanded: !current.descriptionExpanded));
    }
  }
}