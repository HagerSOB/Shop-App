
import 'package:shop_app/modles/product_modle.dart';
import 'package:shop_app/helper/api_class.dart';


class AllProductsService {
  Future<List<ProductModle>> getAllProduct() async {
    List<dynamic> data = await Api().get(url:"https://fakestoreapi.com/products");
List<ProductModle> produstsList = [];
for (int i = 0; i < data.length; i++) {
  produstsList.add(ProductModle.fromJson(data[i]));
}
return produstsList;


  }
}