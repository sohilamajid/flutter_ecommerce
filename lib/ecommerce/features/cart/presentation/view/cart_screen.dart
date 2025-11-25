import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_iti/ecommerce/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_iti/ecommerce/features/cart/presentation/cubit/cart_state.dart';
import 'package:flutter_iti/ecommerce/features/cart/presentation/widgets/card_item.dart';
import 'package:flutter_iti/widgets/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CartCubit>().loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          isCenter: true,
          title: tr("cart"),
          actions: [
            Icon(Icons.card_travel_sharp),
            SizedBox(width: 20.w,),
          ],
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            else if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return const Center(child: Text('Cart is empty'));
              }

              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
                      itemCount: state.items.length,
                      itemBuilder: (context, index) => CardItem(item: state.items[index]),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(16.r)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          offset: Offset(0, -2),
                          blurRadius: 6.r,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total:',
                              style: TextStyle(
                                  fontSize: 16.sp, fontWeight: FontWeight.w600),
                            ),
                            Text(
                              '\$${state.total.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: AppColors.purpleColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {

                                },
                                icon: Icon(Icons.payment, size: 18.sp , color: Colors.white,),
                                label: Text('Checkout',
                                    style: TextStyle(fontSize: 14.sp, color: Colors.white)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.purpleColor,
                                  padding:
                                  EdgeInsets.symmetric(vertical: 12.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () =>
                                    context.read<CartCubit>().clearCart(),
                                icon: Icon(Icons.delete_forever, size: 18.sp),
                                label: Text('Clear Cart',
                                    style: TextStyle(fontSize: 14.sp)),
                                style: OutlinedButton.styleFrom(
                                  padding:
                                  EdgeInsets.symmetric(vertical: 12.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                      ],
                    ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
