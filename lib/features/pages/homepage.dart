import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:tripscout/core/const/app_sizes.dart';
import 'package:tripscout/core/extensions/app_extensions.dart';
import 'package:tripscout/data/model/imagedata.dart';
import 'package:tripscout/features/widgets/homepage_cateogry.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: context.width,
        height: context.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topStart,
            colors: [Color(0xffffffff), Color(0xffFBD786)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSizes.kspace10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: AppSizes.kspace12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Discover the',
                        style: context.text.displaySmall?.copyWith(
                          fontFamily: 'cinzel',
                          color: context.color.secondary,
                        ),
                      ),
                      Text(
                        'magic of world!',
                        style: context.text.displaySmall?.copyWith(
                          fontFamily: 'cinzel',
                          color: context.color.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(AppSizes.kspace16),
                Padding(
                  padding: const EdgeInsets.only(left: AppSizes.kspace12),
                  child: const HomepageCateogry(),
                ),
                const Gap(AppSizes.kspace16),
                Expanded(
                  child: ListView.builder(
                    itemCount: imagelist.length,
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: () => context.pushReplacement(
                          "/detail",
                          extra: imagelist[index],
                        ),
                        child: Container(
                          height: 300,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(imagelist[index].image),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: AppSizes.kspace20,
                              horizontal: AppSizes.kspace12,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  imagelist[index].name,
                                  style: context.text.displaySmall?.copyWith(
                                    color: context.color.primary,
                                    fontFamily: 'cinzel',
                                  ),
                                ),
                                Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(2),
                                        color: context.color.primary,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 3,
                                          horizontal: AppSizes.kspace12,
                                        ),
                                        child: Text(
                                          imagelist[index].date,
                                          style: context.text.bodyMedium
                                              ?.copyWith(
                                                fontFamily: 'poppins',
                                                fontWeight: FontWeight.bold,
                                                color: context.color.secondary,
                                              ),
                                        ),
                                      ),
                                    ),
                                    const Gap(AppSizes.kspace8),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(2),
                                        color: context.color.primary,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4,
                                          horizontal: AppSizes.kspace12,
                                        ),
                                        child: Text(
                                          imagelist[index].europeaname,
                                          style: context.text.bodyMedium
                                              ?.copyWith(
                                                fontFamily: 'poppins',
                                                fontWeight: FontWeight.bold,
                                                color: context.color.secondary,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
