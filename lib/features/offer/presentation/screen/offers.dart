import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';
import 'package:yalla_gai_driver/features/offer/presentation/widgets/offer.dart';

class Offers extends StatefulWidget {
  const Offers({Key? key}) : super(key: key);

  @override
  _OffersState createState() => _OffersState();
}

class _OffersState extends State<Offers> {
  final offers = [
    Offer(price: 3, offerType: 'Lite', desc: '“ Zero Commission a day ”'),
    Offer(price: 25, offerType: 'Premium', desc: '“ Zero Commission a week ”')
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: 'Offers',
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Stack(
                  children: [
                    SvgPicture.asset(
                      height: 236,
                      width: 158,
                      offerBalanceCard,
                    ),
                    Positioned(
                      top: 8.h,
                      left: 8.w,
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            walletIcon,
                          ),
                          Gap(
                            w: 10,
                          ),
                          Text(
                            "Balance",
                            selectionColor: white,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge!
                                .copyWith(
                                    fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 8.h,
                      left: 8.w,
                      child: Text(
                        "250 JOD",
                        selectionColor: white,
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge!
                            .copyWith(
                                fontSize: 40, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(
                h: 10,
              ),
              Container(
                height: 8.h,
                decoration: BoxDecoration(color: primaryColorLight),
                child: Center(
                  child: Text('“ Use our products now!!! ”'),
                ),
              ),
              Gap(),
              Container(
                  width: 100.w,
                  padding: EdgeInsets.only(left: 32, top: 8, bottom: 8),
                  child: Text(
                    'Our products',
                    style: Theme.of(context)
                        .textTheme
                        .displayLarge!
                        .copyWith(fontSize: 24, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.start,
                  )),
              SizedBox(
                  height: 300,
                  child: ListView.separated(
                      clipBehavior: Clip.antiAlias,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (BuildContext context, int index) =>
                          const Gap(
                            w: 20,
                          ),
                      itemCount: offers.length + 1,
                      itemBuilder: (BuildContext context, int index) {
                        if (index == 0)
                          return const Gap(
                            w: 20,
                          );
                        return offers[index - 1];
                      })),
            ],
          ),
        ));
  }
}
