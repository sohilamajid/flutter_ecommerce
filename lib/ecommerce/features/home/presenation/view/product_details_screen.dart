import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_iti/ecommerce/features/home/data/models/product_model.dart';
import 'package:flutter_iti/widgets/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        isCenter: true,
        title: "Product Details",
        color: AppColors.purpleColor,
        actions: [Icon(Icons.shopping_cart), Icon(Icons.favorite_border)],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.network(
                    product.thumbnail ?? "",
                    width: double.infinity,
                    height: 250.h,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) => Image.asset(
                          "assets/images/logo.png",
                          width: double.infinity,
                          height: 250.h,
                          fit: BoxFit.cover,
                        ),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                product.title ?? "",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  SizedBox(width: 4.w),
                  Text(
                    '${product.rating ?? 0}',
                    style: TextStyle(fontSize: 16.sp),
                  ),
                  const Spacer(),
                  Text(
                    product.price.toString(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text(
                (product.stock ?? 0 ) > 0
                    ? 'In stock : ${product.stock}'
                    : 'out_of_stock'.tr() ,style: TextStyle(
                fontSize: 16.sp,
                color: (product.stock ?? 0) > 0 ? Colors.green : Colors.red,
              ),),
              SizedBox(height: 10.h),
              Text(product.description ?? "no description" , style: TextStyle(
                fontSize: 16.sp,
              ),),
              SizedBox(height: 10.h,),
              Divider(thickness: 1,)
            ],
          ),
        ),
      ),
    );
  }
}
