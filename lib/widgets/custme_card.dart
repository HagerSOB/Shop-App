import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shop_app/modles/product_modle.dart';
import 'package:shop_app/screens/update_product.dart';

import '../cubits/card_cubit.dart';

class CustomCard extends StatefulWidget {
  const CustomCard({super.key, required this.Product});
  final ProductModle Product;

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  bool isFavorite = false;
  bool isadd = false;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          UpdateProductPage.id,
          arguments: widget.Product,
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 40,
                  color: Colors.grey.withOpacity(0.2),
                  offset: const Offset(8, 8),
                ),
              ],
            ),
            child: Card(
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.Product.title.length > 12
                          ? widget.Product.title.substring(0, 12)
                          : widget.Product.title,
                      style: const TextStyle(color: Colors.grey, fontSize:16),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          r"$" " ${widget.Product.price.toString()}",
                          style: const TextStyle(
                              color: Colors.black, fontSize: 12),
                        ),
                        IconButton(
                          icon: Icon(
                            FontAwesomeIcons.cartPlus,
                            color: context.watch<CartCubit>().isInCart(widget.Product)
                                ? Colors.black
                                : Colors.grey,
                          ),
                          onPressed: () {
                            final cubit = context.read<CartCubit>();
                            if (cubit.isInCart(widget.Product)) {
                              cubit.removeProduct(widget.Product);
                            } else {
                              cubit.addProduct(widget.Product);
                            }
                          },
                        ),

                        IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 10,
            bottom: 95,
            child: Image.network(
              widget.Product.image,
              height: 100,
              width: 100,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 20, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
