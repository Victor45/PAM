import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab2/cubit/home/home_state.dart';
import 'package:lab2/data/repositories/store_repository.dart';

import '../../data/models/home/home_data.dart';

class HomeCubit extends Cubit<HomeState> {
  final StoreRepository _repository;

  HomeCubit(this._repository) : super(const HomeLoading());

  Future<void> loadHome() async {
    emit(const HomeLoading());
    try {
      final data = await _repository.getHomeData();
      final selectedId = data.categories
        .firstWhere((c) => c.selected, orElse: () => data.categories.first)
        .id;
      emit(_stateFor(data, selectedId));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void selectCategory(String categoryId){
    final current = state;
    if (current is HomeLoaded) {
      emit(_stateFor(current.data, categoryId));
    }
  }

  HomeState _stateFor(HomeData data, String categoryId){
    final hasProducts =
        data.featureProducts.any((p) => p.categoryId == categoryId) ||
        data.recommended.any((p) => p.categoryId == categoryId) ||
        data.heroBanners.any((b) => b.categoryId == categoryId) ||
        data.newCollections.any((c) => c.categoryId == categoryId) ||
        data.topCollections.any((c) => c.categoryId == categoryId) ||
        data.categoryPromos.any((p) => p.categoryId == categoryId);

    return hasProducts
        ? HomeSuccess(data, categoryId)
        : HomeEmpty(data, categoryId);
  }
}
