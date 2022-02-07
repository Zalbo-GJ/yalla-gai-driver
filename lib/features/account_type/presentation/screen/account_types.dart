import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/routes/paths.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_button.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';

class AccountTypes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Account Type'),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AccountType(
                    name: 'Bronze',
                    starColor: Color(0xFFCD7F32),
                  ),
                  Gap(),
                  AccountType(
                    name: 'Silver',
                    starColor: Color(0xFFC0C0C0),
                    price: 40,
                    minRating: 4.80,
                  ),
                  Gap(),
                  AccountType(
                    name: 'Gold',
                    starColor: Color(0xFFFFD800),
                    price: 60,
                    minRating: 4.95,
                  ),
                  Gap(
                    h: 30,
                  ),
                  Center(
                    child: CustomButton(
                      width: 50.w,
                      buttonText: 'More Details',
                      borderRadius: 10,
                      onPressed: () {
                        context.push(accountTypeDetail);
                      },
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountType extends StatelessWidget {
  final num? minRating;
  final num? price;
  final Color? starColor;
  final String name;

  const AccountType(
      {super.key,
      required this.name,
      this.minRating,
      this.price,
      this.starColor});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(accountTypeCard),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: starColor,
                          borderRadius: BorderRadius.circular(16)),
                      child: Center(
                        child: Icon(
                          Icons.star,
                          color: white,
                          size: 16,
                        ),
                      ),
                    ),
                    Gap(
                      w: 10,
                    ),
                    Text(
                      name,
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: white),
                    )
                  ],
                ),
                Gap(
                  h: 20,
                ),
                Text(
                  price != null ? '$price/Month' : 'For All Users',
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      fontSize: 24, fontWeight: FontWeight.w600, color: white),
                ),
                Gap(
                  h: 20,
                ),
                Text(
                  minRating != null
                      ? 'Availability : Not < $minRating'
                      : 'Availability: For All Drivers',
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      fontSize: 18, fontWeight: FontWeight.w500, color: white),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
