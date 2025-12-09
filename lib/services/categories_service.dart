import 'package:shop_app/helper/api_class.dart';
import 'package:shop_app/modles/product_modle.dart';

class CategoriesService{
  Future< List<ProductModle>>  getCategoriesProducts({required String categoryName})async{
    List<dynamic> data=  await Api().get(url:"https://fakestoreapi.com/products/category/${categoryName}");

  List<ProductModle> produstsList = [];
  for (int i = 0; i < data.length; i++) {
    produstsList.add(ProductModle.fromJson(data[i]));
  }
  return produstsList;

}
}



