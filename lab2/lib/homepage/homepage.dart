
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab2/cubit/home/home_cubit.dart';
import 'package:lab2/cubit/home/home_state.dart';
import 'package:lab2/homepage/cards.dart';
import 'package:lab2/homepage/partyBanner.dart';
import 'package:lab2/homepage/productList.dart';
import 'package:lab2/homepage/recommendedList.dart';
import 'package:lab2/common/section_title.dart';

import '../data/models/home/home_data.dart';
import 'autumnBanner.dart';
import 'categories.dart';
import 'gridSection.dart';
import 'header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) => switch (state) {
            HomeLoading() => const Center(child: CircularProgressIndicator()),
            HomeError(:final message) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                      onPressed: () => context.read<HomeCubit>().loadHome(),
                      child: const Text('Retry'),
                  ),
                ],
              )
            ),
            HomeLoaded() => _HomeContent(state: state),
          },
        )
      ),
    );
  }
}

class _HomeContent extends StatelessWidget{
  final HomeLoaded state;

  const _HomeContent({required this.state});

  @override
  Widget build(BuildContext context) {
    final isEmpty = state is HomeEmpty;
    final data = state.data;
    final cubit = context.read<HomeCubit>();
    final heroBanner = state.visibleHeroBanner;
    final party = state.visibleNewCollection;
    final tops = state.visibleTopCollection;
    final noFeaturedProducts = state.visibleFeatured.isEmpty;
    final noRecommended = state.visibleRecommended.isEmpty;
    final promos = state.visibleCategoryPromos;


    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(),
          SizedBox(height: 36),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 35),
            child: Categories(
                categories: data.categories,
              selectedId: state.selectedCategoryId,
              onSelected: cubit.selectCategory,
            ),
          ),
          if (isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: Text('No products in this category')),
            ),
          if(heroBanner != null)...[
            SizedBox(height: 36),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: AutumnBanner(banner: heroBanner),
            )
          ],
          if (!noFeaturedProducts)...[
            SizedBox(height: 32),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: SectionTitle(title: 'Feature Products'),
            ),
            SizedBox(height: 16),
            ProductList(products: state.visibleFeatured),
          ],
          if(party != null)...[
            SizedBox(height: 24),
            PartyBanner(collection: party)
          ],
          if(!noRecommended)...[
            SizedBox(height: 32),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: SectionTitle(title: 'Recommended'),
            ),
            SizedBox(height: 16),
            RecommendedList(products: state.visibleRecommended),
          ],
          if(tops.isNotEmpty)...[
            SizedBox(height: 32,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: SectionTitle(title: 'Top Collection'),
            ),
            SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: CollectionCards(collections: tops),
            )
          ],
          if (promos.isNotEmpty)...[
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: GridSection(promos: promos),
            )
          ],
        ],
      ),
    );
  }
}