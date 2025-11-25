import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_iti/ecommerce/features/cart/data/models/cart_item.dart';
import 'package:flutter_iti/ecommerce/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_iti/ecommerce/features/fav/data/models/favourite_item.dart';
import 'package:flutter_iti/ecommerce/features/fav/presentation/cubit/favourite_cubit.dart';
import 'package:flutter_iti/ecommerce/features/home/data/models/product_model.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/view/product_details_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailsScreen(product: product),
            ),
          ),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: product.thumbnail ?? "",
                    imageBuilder:
                        (context, imageProvider) => ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
                            width: 180.w,
                            height: 140.h,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                    placeholder: (context, image) {
                      return Container(
                        width: 180.w,
                        height: 140.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF2F0F3),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[500]!,
                              offset: const Offset(0.0, 0.0),
                              blurRadius: 13.0,
                              spreadRadius: 2.0,
                            ),
                          ],
                        ),
                      );
                    },
                    errorWidget: (context, url, error) {
                      return SizedBox(
                        width: 180.w,
                        height: 140.h,
                        child: Image.asset(
                          "assets/images/logo.png",
                          fit: BoxFit.fitHeight,
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: BlocBuilder<FavouritesCubit, List<FavoriteItem>>(
                    builder: (context, state) {
                      final cubit = context.read<FavouritesCubit>();
                      final isFav = cubit.isFavorite(product.id ?? 0);
                      return GestureDetector(
                        onTap: () {
                          cubit.toggleFavorite(
                            FavoriteItem(
                              productId: product.id ?? 0,
                              title: product.title ?? "",
                              thumbnail: product.thumbnail ?? "",
                              price: product.price ?? 0,
                              rating: product.rating ?? 0,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFav
                                    ? 'Removed from favorites'
                                    : 'Added to favorites',
                              ),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.white,
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: Colors.red,
                            size: 20.r,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                product.title ?? "",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16.r),
                  SizedBox(width: 4.w),
                  Text(
                    (product.rating ?? 0).toString(),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '\$${(product.price ?? 0).toString()}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 4.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                (product.stock ?? 0) > 0 ? tr("in_stock") : tr('out_of_stock'),
                style: TextStyle(
                  color: (product.stock ?? 0) > 0 ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                      (product.stock ?? 0) > 0
                          ? () {
                            context.read<CartCubit>().addToCart(
                              CartItem(
                                productId: product.id ?? 1,
                                title: product.title ?? "no title",
                                price: product.price ?? 0.0,
                                quantity: 1,
                                thumbnail: product.thumbnail ?? "",
                              ),
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(tr('added_to_cart')),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          }
                          : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pinkColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.add_shopping_cart),
                      SizedBox(width: 7.w),
                      Text(
                        tr('add_to_cart'),
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
