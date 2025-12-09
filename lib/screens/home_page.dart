import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shop_app/modles/product_modle.dart';
import 'package:shop_app/screens/card_page.dart';
import 'package:shop_app/services/get_all_product_service.dart';
import 'package:shop_app/widgets/custme_card.dart';

import 'add_product_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static String id = "HomePage";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AddProductPage.id,
              );
            },
            icon: const Icon(
              FontAwesomeIcons.add,
              color: Colors.black,
            ),
          )
          ,IconButton(
            onPressed: () {
              Navigator.pushNamed(
                  context,
                CartPage.id,);
            },
            icon: const Icon(
              FontAwesomeIcons.cartPlus,
              color: Colors.black,
            ),
          )
        ],
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: const Text(
          "New Trend",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 85),
        child: FutureBuilder<List<ProductModle>>(
          future: AllProductsService().getAllProduct(),
          builder: (context, snapshot) {
            // لسه بيحمل
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            // لو فيه Error
            else if (snapshot.hasError) {
              print("API Error: ${snapshot.error}");
              return Center(
                  child: Text("حصل خطأ في تحميل البيانات: ${snapshot.error}"));
            }

            // لو عندنا بيانات
            else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
              List<ProductModle> products = snapshot.data!;
              print("Products Loaded: ${products.length}");
              return GridView.builder(
                itemCount: products.length,
                clipBehavior: Clip.none,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 85,
                ),
                itemBuilder: (context, index) =>
                    CustomCard(Product: products[index]),
              );
            }

            // لو الداتا راجعة فاضية
            else {
              print("No Products Found");
              return const Center(child: Text("لا يوجد منتجات لعرضها"));
            }
          },
        ),
      ),
    );
  }
}
