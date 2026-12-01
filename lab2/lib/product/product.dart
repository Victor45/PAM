// import 'package:flutter/material.dart';
// import 'package:lab2/product/productHeader.dart';
// import 'package:lab2/product/productInfo.dart';
// import 'package:lab2/product/addToCart.dart';
//
// import '../resources/app_colors.dart';
//
// class ProductPage extends StatelessWidget{
//   const ProductPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.productBGColor,
//       body: const SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               ProductHeader(),
//               ProductInfo(),
//               AddToCart(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab2/cubit/product/product_cubit.dart';
import 'package:lab2/cubit/product/product_state.dart';
import 'package:lab2/data/repositories/store_repository.dart';
import 'package:lab2/product/productHeader.dart';
import 'package:lab2/product/productInfo.dart';
import 'package:lab2/product/addToCart.dart';

import '../resources/app_colors.dart';

class ProductPage extends StatelessWidget {
  final String productId;

  const ProductPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductCubit(StoreRepository(), productId)..loadProduct(),
      child: const _ProductView(),
    );
  }
}

class _ProductView extends StatelessWidget {
  const _ProductView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.productBGColor,
      body: SafeArea(
        child: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) => switch (state) {
            ProductLoading() =>
            const Center(child: CircularProgressIndicator()),
            ProductError(:final message, :final canRetry) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  if (canRetry)
                    ElevatedButton(
                      onPressed: () =>
                          context.read<ProductCubit>().loadProduct(),
                      child: const Text('Retry'),
                    ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Back'),
                  ),
                ],
              ),
            ),
            ProductSuccess(:final product, :final isFavorite) =>
              SingleChildScrollView(
              child: Column(
                children: [
                  ProductHeader(
                    imageUrls: product.galleryImageUrls,
                    isFavorite: isFavorite,
                    onFavorite: () => context.read<ProductCubit>().toggleFavorite(),
                  ),
                  ProductInfo(state: state),
                  AddToCart(
                    label: state.product.actions.addToCartLabel,
                    enabled: state.product.actions.canAddToCart,
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${state.product.name} added to cart')),
                    ),
                  ),
                ],
              ),
            ),
          },
        ),
      ),
    );
  }
}