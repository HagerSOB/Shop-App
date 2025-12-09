import 'package:shop_app/helper/api_class.dart';
import 'package:shop_app/modles/product_modle.dart';

class AddProduct {
  Future<ProductModle> addProduct({
    required String title,
    required String price,
    required String description,
    required String image,
    required String category,
  }) async {
    final data = await Api().post(
      url: "https://fakestoreapi.com/products",
      body: {
        "title": title,
        "price": price,
        "description": description,
        "image": image,
        "category": category,
      },
      token: null,
    );

    return ProductModle.fromJson(data);
  }
}
