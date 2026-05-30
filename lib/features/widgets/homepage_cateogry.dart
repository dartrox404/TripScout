import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tripscout/core/const/app_sizes.dart';
import 'package:tripscout/core/extensions/app_extensions.dart';
import 'package:tripscout/data/model/category.dart';

class HomepageCateogry extends StatefulWidget {
  const HomepageCateogry({super.key});

  @override
  State<HomepageCateogry> createState() => _HomepageCateogryState();
}

class _HomepageCateogryState extends State<HomepageCateogry> {
  int tracker = 0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          categorylist.length,
          (index) => GestureDetector(
            onTap: () {
              setState(() {
                tracker = index;
              });
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: tracker == index ? 1.15 : 1,
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    margin: const EdgeInsets.only(right: AppSizes.kspace12),
                    child: Text(
                      categorylist[index],
                      style: context.text.bodyMedium?.copyWith(
                        fontFamily: 'raleway',
                        color: context.color.secondary,
                      ),
                    ),
                  ),
                ),
                const Gap(AppSizes.kspace5),
                tracker == index
                    ? Container(
                        height: 1,
                        width: AppSizes.kspace32,
                        decoration: BoxDecoration(
                          color: context.color.secondary,
                          borderRadius: BorderRadius.circular(
                            AppSizes.kspace32,
                          ),
                        ),
                      )
                    : SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
