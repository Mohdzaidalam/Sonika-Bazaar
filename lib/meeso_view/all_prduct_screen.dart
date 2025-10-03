import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rechargeapp/meeso_view/product_detail_screen.dart';

import '../widgets/constructor/product_list.dart';

class AllPrductScreen extends StatelessWidget {
  const AllPrductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Products"),
      ),
      body: SingleChildScrollView(
        child: InkWell(
          onTap: (){
            Get.to(ProductDetailScreen());
          },
          child: ProductList(
            title: const Text("Title"),
            price: const Text("Price"),
            smallDescription: const Text("Small Description"),
            rating: const Text("Rating"),
          ),
        ),
      ),
    );
  }
}