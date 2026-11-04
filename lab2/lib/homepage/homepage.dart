import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:lab2/homepage/cards.dart';
import 'package:lab2/homepage/partyBanner.dart';
import 'package:lab2/homepage/productList.dart';
import 'package:lab2/homepage/recommendedList.dart';
import 'package:lab2/commom/section_title.dart';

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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Header(),
              SizedBox(height: 36),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 35),
                child: Categories(),
              ),
              SizedBox(height: 36),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: AutumnBanner(),
              ),
              SizedBox(height: 32),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: SectionTitle(title: 'Feature Products'),
              ),
              SizedBox(height: 16),
              ProductList(),
              SizedBox(height: 24),
              PartyBanner(),
              SizedBox(height: 32),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: SectionTitle(title: 'Recommended'),
              ),
              SizedBox(height: 16),
              RecommendedList(),
              SizedBox(height: 32,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: SectionTitle(title: 'Top Collection'),
              ),
              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: CollectionCards(),
              ),
              SizedBox(height: 24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: GridSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}