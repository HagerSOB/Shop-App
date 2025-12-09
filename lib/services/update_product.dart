import 'package:shop_app/helper/api_class.dart';
import 'package:shop_app/modles/product_modle.dart';

class upDateProductServices{
  Future<ProductModle> updateProduct(
      {required String title,
        required String price,
        required String description,
        required String image,
        required int id,
        required String category}) async {
    print("PRODUCT ID=$id");
    Map<String,dynamic> data= await Api().put(url: "https://fakestoreapi.com/products/:id", body: {
      "title": title,
      "price": price,
      "description": description,
      "image": image, //i.pravatar.cc
      "category": category
    });
    return ProductModle.fromJson(data);
  }
}
