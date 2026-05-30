import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:tripscout/core/const/app_sizes.dart';
import 'package:tripscout/core/extensions/app_extensions.dart';
import 'package:tripscout/data/model/imagedata.dart';

class Detailpage extends StatelessWidget {
  const Detailpage({super.key, required this.x});
  final Imagedata x;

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
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  x.image,
                  height: context.height * .65,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSizes.kspace16,
                    horizontal: AppSizes.kspace8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        x.name,
                        style: context.text.displaySmall?.copyWith(
                          fontFamily: 'cinzel',
                          color: context.color.secondary,
                        ),
                      ),
                      const Gap(AppSizes.kspace10),
                      Row(
                        children: [
                          Text(
                            'France🇫🇷',
                            style: context.text.bodyLarge?.copyWith(
                              fontFamily: 'poppins',
                              color: context.color.secondary,
                            ),
                          ),
                          const Gap(AppSizes.kspace8),
                          Text(
                            '5.0(26 Reviews)',
                            style: context.text.bodyLarge?.copyWith(
                              fontFamily: 'poppins',
                              color: context.color.secondary,
                            ),
                          ),
                        ],
                      ),
                      const Gap(AppSizes.kspace10),
                      Text(
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        'Immerseve yourself in purple hazy dream of the vanzuila platuea,Walk through endless row of bloomming lavender,visit tradional esstional in the world ',
                        style: context.text.bodyMedium?.copyWith(
                          fontFamily: 'raleway',
                          color: context.color.secondary,
                        ),
                      ),
                      const Gap(AppSizes.kspace24),
                      SizedBox(
                        width: context.width,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppSizes.kradiusSm,
                              ),
                            ),
                          ),
                          onPressed: () {},
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'Book Tour • \$920 / 3 days',
                              style: context.text.bodyMedium?.copyWith(
                                fontFamily: 'poppins',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: 50,
              left: 30,
              child: GestureDetector(
                onTap: () => context.go('/home'),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xffFBD786),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.arrow_back,
                      color: context.color.secondary,
                    ),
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
