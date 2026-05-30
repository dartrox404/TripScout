import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:tripscout/core/const/app_sizes.dart';
import 'package:tripscout/core/extensions/app_extensions.dart';

class Onboard extends StatelessWidget {
  const Onboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: context.width,
        height: context.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topStart,
            end: AlignmentGeometry.bottomEnd,
            colors: [Color(0xffffffff), Color(0xffFBD786)],
          ),
        ),
        child: Stack(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSizes.kspace10,
                  horizontal: AppSizes.kspace12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Bloom',
                          style: context.text.displaySmall?.copyWith(
                            fontFamily: 'cinzel',
                            color: context.color.secondary,
                          ),
                        ),
                        Text(
                          'Your Wolrd',
                          style: context.text.displaySmall?.copyWith(
                            fontFamily: 'cinzel',
                            color: context.color.secondary,
                          ),
                        ),
                        Gap(AppSizes.kspace8),
                        Text(
                          'Explore the most picturesque lavendar',
                          style: context.text.bodyMedium?.copyWith(
                            fontFamily: 'raleway',
                            color: context.color.secondary,
                          ),
                        ),
                        Text(
                          'feilds and hidden gems of world',
                          style: context.text.bodyMedium?.copyWith(
                            fontFamily: 'raleway',
                            color: context.color.secondary,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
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
                            onPressed: () => context.go('/home'),
                            child: Text(
                              'Sign in',
                              style: context.text.bodyMedium?.copyWith(
                                fontFamily: 'poppins',
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Don\'t have an account',
                              style: context.text.bodyMedium?.copyWith(
                                fontFamily: 'raleway',
                                color: context.color.secondary,
                              ),
                            ),
                            const Gap(AppSizes.kspace5),
                            Text(
                              "login",
                              style: context.text.bodyMedium?.copyWith(
                                fontFamily: 'poppins',
                                color: context.color.secondary,
                              ),
                            ),
                          ],
                        ),
                        const Gap(AppSizes.kspace16),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: -50,
              bottom: 240,
              child: CircleAvatar(
                radius: 150,
                backgroundImage: AssetImage(
                  'assets/images/679a582fcba760aa6ab07da14404079c.webp',
                ),
              ),
            ),
            Positioned(
              right: 70,
              height: 200,
              width: 200,
              bottom: 150,
              child: Container(
                decoration: BoxDecoration(
                  color: context.color.primary,
                  border: Border.all(color: Colors.transparent, width: 2),
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/Dreamy Hot Air Balloons.webp',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              right: -100,
              height: 300,
              width: 300,
              bottom: 240,
              child: Container(
                decoration: BoxDecoration(
                  color: context.color.primary,
                  border: Border.all(color: Colors.transparent, width: 2),
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/download (5).webp',
                    fit: BoxFit.cover,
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
