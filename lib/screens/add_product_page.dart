import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:shop_app/services/add_product.dart';
import 'package:shop_app/widgets/custme_text_field.dart';
import 'package:shop_app/widgets/custom_button_field.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});
  static String id = "AddProductPage";

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  String? desc, image, proName, price, category;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Add New Product",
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
                const SizedBox(height: 100),
                CustomTextFilde(
                  onChanged: (data) => proName = data,
                  hintText: 'Product name',
                ),
                const SizedBox(height: 20),
                CustomTextFilde(
                  onChanged: (data) => desc = data,
                  hintText: 'Description',
                ),
                const SizedBox(height: 20),
                CustomTextFilde(
                  inputType: TextInputType.number,
                  onChanged: (data) => price = data,
                  hintText: 'Price',
                ),
                const SizedBox(height: 20),
                CustomTextFilde(
                  onChanged: (data) => image = data,
                  hintText: 'Image URL',
                ),
                const SizedBox(height: 20),
                CustomTextFilde(
                  onChanged: (data) => category = data,
                  hintText: 'Category',
                ),
                const SizedBox(height: 40),
                CustomButton(
                  text: 'Add Product',
                  onTap: () async {
                    if (proName == null ||
                        desc == null ||
                        price == null ||
                        image == null ||
                        category == null) {
                      print('❌ Please fill all fields');
                      return;
                    }

                    setState(() => isLoading = true);
                    try {
                      final response = await AddProduct().addProduct(
                        title: proName!,
                        price: price!,
                        description: desc!,
                        image: image!,
                        category: category!,
                      );

                      print("✅ Product added successfully!");
                      print("Response: $response");
                    } catch (e) {
                      print(" Error while adding product: $e");
                    }
                    setState(() => isLoading = false);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
