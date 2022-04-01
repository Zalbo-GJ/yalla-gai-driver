import 'dart:ui';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';

class Offer extends StatelessWidget {
  final num price;
  final String offerType;
  final String desc;

  const Offer(
      {super.key,
      required this.price,
      required this.offerType,
      required this.desc});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              height: 200,
              width: 180,
              decoration: BoxDecoration(
                  color: primaryColorDark,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10))),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    offerType,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 20,
                        color: white,
                        fontWeight: FontWeight.w700),
                  ),
                  Gap(
                    h: 5,
                  ),
                  Text(
                    desc,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 12,
                        color: white,
                        fontWeight: FontWeight.w400),
                  ),
                  Gap(
                    h: 20,
                  ),
                  SvgPicture.asset(dashedDivider),
                  Gap(
                    h: 30,
                  ),
                  Text(
                    '$price JOD',
                    selectionColor: white,
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        fontSize: 30,
                        color: white,
                        fontWeight: FontWeight.w700),
                  )
                ],
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                width: 70,
                decoration: const BoxDecoration(
                    color: primaryColorLight,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10))),
                child: Center(
                  child: Text(
                    '10%',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
            ),
            Positioned(right: 10, top: 10, child: SvgPicture.asset(offerTick)),
            Positioned(
                top: 100,
                left: -10,
                child: Icon(
                  Icons.circle,
                  color: white,
                )),
            Positioned(
                top: 100,
                right: -10,
                child: Icon(
                  Icons.circle,
                  color: white,
                )),
          ],
        ),
        InkWell(
          onTap: () {
            showGeneralDialog(
              barrierDismissible: true,
              barrierLabel: '',
              barrierColor: Colors.black38,
              transitionDuration: Duration(milliseconds: 500),
              pageBuilder: (ctx, anim1, anim2) => AlertDialog(
                  content: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  SvgPicture.asset(
                    width: 30.w,
                    height: 20.h,
                    offerTick,
                    color: primaryColorDark,
                  ),
                  Divider(),
                  Text(
                    'Congratulations, you’re now a $offerType Plan user',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                  Gap(),
                ]),
              )),
              transitionBuilder: (ctx, anim1, anim2, child) => BackdropFilter(
                filter: ImageFilter.blur(
                    sigmaX: 4 * anim1.value, sigmaY: 4 * anim1.value),
                child: FadeTransition(
                  child: child,
                  opacity: anim1,
                ),
              ),
              context: context,
            );
          },
          child: Container(
            width: 180,
            decoration: BoxDecoration(
                color: primaryColorLight,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10))),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Buy now',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
