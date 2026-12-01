import 'package:equatable/equatable.dart';
import 'package:lab2/data/models/product/product.dart';

sealed class ProductState extends Equatable{
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductLoading extends ProductState {
  const ProductLoading();
}

class ProductError extends ProductState {
  final String message;
  final bool canRetry;

  const ProductError(this.message, {this.canRetry = true});

  @override
  List<Object?> get props => [message, canRetry];
}

class ProductSuccess extends ProductState {
  final Product product;
  final String selectedColorId;
  final String selectedSize;
  final bool isFavorite;
  final bool descriptionExpanded;

  const ProductSuccess({
    required this.product,
    required this.selectedColorId,
    required this.selectedSize,
    required this.isFavorite,
    required this.descriptionExpanded,
  });

  ProductSuccess copyWith({
    String? selectedColorId,
    String? selectedSize,
    bool? isFavorite,
    bool? descriptionExpanded,
  }) =>
      ProductSuccess(
        product: product,
        selectedColorId: selectedColorId ?? this.selectedColorId,
        selectedSize: selectedSize ?? this.selectedSize,
        isFavorite: isFavorite ?? this.isFavorite,
        descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
      );

  @override
  List<Object?> get props => [
    product,
    selectedColorId,
    selectedSize,
    isFavorite,
    descriptionExpanded,
  ];
}