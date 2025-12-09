import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shop_app/cubits/card_cubit.dart';
import 'package:shop_app/screens/add_product_page.dart';
import 'package:shop_app/screens/card_page.dart';
import 'package:shop_app/screens/home_page.dart';
import 'package:shop_app/screens/update_product.dart';

void main() {
  runApp(
      BlocProvider(
        create: (_) => CartCubit(),
        child: const StorApp(),
      ),
  );
}

class StorApp extends StatelessWidget {
  const StorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomePage.id:(context)=>HomePage()
       , UpdateProductPage.id:(context)=>UpdateProductPage()
        , AddProductPage.id:(context)=>AddProductPage(),
        CartPage.id:(context)=>CartPage()

      },
      initialRoute: HomePage.id,);
  }
}
