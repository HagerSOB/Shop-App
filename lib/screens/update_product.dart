import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:shop_app/modles/product_modle.dart';
import 'package:shop_app/services/update_product.dart';
import 'package:shop_app/widgets/custme_text_field.dart';
import 'package:shop_app/widgets/custom_button_field.dart';

class UpdateProductPage extends StatefulWidget {
  UpdateProductPage({super.key});
  static String id = "UpDateProduct";

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  String? desc, image, proName;

  String? price;
  bool islooding=false;

  @override
  Widget build(BuildContext context) {
    ProductModle product =
        ModalRoute.of(context)!.settings.arguments as ProductModle;
    return ModalProgressHUD(
      inAsyncCall: islooding,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "UpDate Product",
            style: TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 100),
                CustomTextFilde(
                  onChanged: (data) {
                    proName = data;
                  },
                  hintText: 'product name',
                ),
                SizedBox(height: 20),
                CustomTextFilde(
                  onChanged: (data) {
                    desc = data;
                  },
                  hintText: 'description',
                ),
                SizedBox(height: 20),
                CustomTextFilde(
                  inputType: TextInputType.number,
                  onChanged: (data) {
                    price = data;
                  },
                  hintText: 'price',
                ),
                SizedBox(height: 20),
                CustomTextFilde(
                  onChanged: (data) {
                    image = data;
                  },
                  hintText: 'image',
                ),
                SizedBox(height: 40),
                CustomButton(
                  text: 'Update',
                  onTap: () async{
                    islooding=true;
                    setState(() {

                    });
                    try{
                      await UpdateProduct(product);
                      print("Success");
                    }
                    catch (e){
                      print(e.toString());

                    }
                    islooding=false;
                    setState(() {

                    });
                    }
                   ,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> UpdateProduct(ProductModle product) async {
   await  upDateProductServices().updateProduct(
        title:proName==null ? product.title: proName!,
         price: price == null ? product.price.toString(): price!,
        description: desc==null ? product.description: desc!,
        image: image==null ? product.image: image!,
        category: product.category,
       id: product.id

     );
  }
}
