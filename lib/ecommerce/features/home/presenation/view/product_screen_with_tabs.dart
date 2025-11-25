import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/core/presentation/cubit/theme_cubit.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/cubit/category_cubit.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/view/products_screen.dart';
import 'package:flutter_iti/widgets/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsScreenWithTabs extends StatelessWidget {
  const ProductsScreenWithTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, List<String>>(
      builder: (context, categories) {
        if (categories.isEmpty) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return DefaultTabController(
          length: categories.length,
          child: Scaffold(
            appBar: CustomAppBar(
              title: 'products'.tr(),
              isCenter: true,
              bottom: TabBar(
                isScrollable: true,
                tabs:
                    categories
                        .map(
                          (c) => Tab(
                            child: Text(
                              c,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15.sp,
                              ),
                            ),
                          ),
                        )
                        .toList(),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.language),
                  onPressed: () {
                    final newLocale =
                        context.locale.languageCode == 'en'
                            ? const Locale('ar')
                            : const Locale('en');
                    context.setLocale(newLocale);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.brightness_6),
                  onPressed: () {
                    context.read<ThemeCubit>().toggleTheme();
                  },
                ),
              ],
            ),
            body: TabBarView(
              children:
                  categories.map((c) => ProductsScreen(category: c)).toList(),
            ),
          ),
        );
      },
    );
  }
}
