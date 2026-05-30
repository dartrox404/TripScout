import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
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
            padding: const EdgeInsets.symmetric(
              vertical: AppSizes.kspace10,
              horizontal: AppSizes.kspace12,
            ),
            child: Column(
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
                const Gap(AppSizes.kspace16),
                const HomepageCateogry(),
                const Gap(AppSizes.kspace16),
                Expanded(
                  child: ListView.builder(
                    itemCount: imagelist.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        height: 300,
                        decoration: BoxDecoration(
                          border: Border.all(color: context.color.secondary),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(imagelist[index].image),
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
