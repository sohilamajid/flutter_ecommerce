import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/features/fav/data/models/favourite_item.dart';
import 'package:flutter_iti/ecommerce/features/fav/presentation/cubit/favourite_cubit.dart';
import 'package:flutter_iti/widgets/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      appBar: CustomAppBar(
        isCenter: true,
        title: tr("favorites"),
        actions: [Icon(Icons.favorite), SizedBox(width: 10.w)],
      ),
      body: BlocBuilder<FavouritesCubit, List<FavoriteItem>>(
        builder: (context, list) {
          if (list.isEmpty) {
            return Center(
              child: Text(
                tr("no_favorites"),
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            );
          }
          return ListView.separated(
            separatorBuilder: (context, index) => SizedBox(height: height * 0.01,),
            itemBuilder: (context, index) {
              final item = list[index];
              return Container(
                height: height * 0.12,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).cardColor,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                      child: Image.network(
                        item.thumbnail,
                        width: width * 0.25,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: width * 0.04),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                          Text(
                            '\$${item.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: width * 0.04,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red, size: width * 0.06),
                      onPressed: () => context.read<FavouritesCubit>().toggleFavorite(item),
                    ),
                  ],
                ),
              );
            },
            itemCount: list.length,
          );
        },
      ),
    );
  }
}
