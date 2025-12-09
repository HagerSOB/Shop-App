
import 'package:shop_app/helper/api_class.dart';
import 'package:shop_app/modles/product_modle.dart';

class AllCategorieServices{

   Future<List<dynamic>> getAllCategories()async{
     List<dynamic> data = await Api().get(url:"https://fakestoreapi.com/products/categories");

       return data;


}


   }
