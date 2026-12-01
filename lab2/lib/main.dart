import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab2/cubit/home/home_cubit.dart';
import 'package:lab2/data/repositories/store_repository.dart';
import 'package:lab2/product/product.dart';
import 'homepage/homepage.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(StoreRepository())..loadHome(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'GemStore',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white,
        ),
        home: const HomePage(),
      ),
    );
  }
  // @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(
  //     debugShowCheckedModeBanner: false,
  //     title: 'GemStore',
  //     theme: ThemeData(
  //       useMaterial3: true,
  //       scaffoldBackgroundColor: Colors.white,
  //     ),
  //     home: const HomePage(),
  //   );
  // }
}
