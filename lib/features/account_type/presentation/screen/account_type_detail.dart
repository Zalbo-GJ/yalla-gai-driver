import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/features/account_type/domain/entity/account_type.dart';
import 'package:yalla_gai_driver/features/account_type/presentation/screen/account_types.dart';
import 'package:yalla_gai_driver/features/account_type/presentation/widgets/check.dart';
import 'package:yalla_gai_driver/features/account_type/presentation/widgets/star.dart';

class AccountTypeDetail extends StatefulWidget {
  const AccountTypeDetail({Key? key}) : super(key: key);

  @override
  _AccountTypeDetailState createState() => _AccountTypeDetailState();
}

class _AccountTypeDetailState extends State<AccountTypeDetail> {
  final accountTypes = [
    Account(
        name: "Bronze",
        color: Color(0xFFCD7F32),
        offers: false,
        priorityOfRequest: false,
        lowestCommission: false,
        incentives: false),
    Account(
        name: "Silver",
        color: Color(0xFFC0C0C0),
        offers: true,
        priorityOfRequest: false,
        lowestCommission: false,
        incentives: true),
    Account(
        name: "Gold",
        color: Color(0xFFFFC101),
        offers: true,
        priorityOfRequest: true,
        lowestCommission: true,
        incentives: true)
  ];
  int accountType = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: 'Account Type',
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Opacity(
                opacity: 0.7,
                child: InkWell(
                  onTap: () {
                    showGeneralDialog(
                      barrierDismissible: true,
                      barrierLabel: '',
                      barrierColor: Colors.black38,
                      transitionDuration: Duration(milliseconds: 100),
                      pageBuilder: (ctx, anim1, anim2) => AlertDialog(
                        content: SizedBox(
                          height: 250,
                          width: 800,
                          child: ListView.separated(
                            shrinkWrap: true,
                            separatorBuilder: (BuildContext context, int index) =>
                                const Divider(),
                            itemCount: accountTypes.length,
                            itemBuilder: (BuildContext context, int index) {
                              return ListTile(
                                leading: Star(color: accountTypes[index].color),
                                title: Text(
                                  accountTypes[index].name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400),
                                ),
                                onTap: () {
                                  setState(() {
                                    accountType = index;
                                  });
                                  context.pop(); // This line closes the dialog
                                },
                              );
                            },
                          ),
                        ),
                      ),
                      transitionBuilder: (ctx, anim1, anim2, child) =>
                          BackdropFilter(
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
                  child: Center(
                    child: Container(
                        padding: EdgeInsets.all(16.0),
                        width: 60.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Row(
                          children: [
                            Star(color: accountTypes[accountType].color),
                            Gap(
                              w: 20,
                            ),
                            Text(accountTypes[accountType].name,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300)),
                            Expanded(child: SizedBox()),
                            Icon(Icons.keyboard_arrow_down)
                          ],
                        )),
                  ),
                ),
              ),
              Gap(
                h: 40,
              ),
              Column(
                children: [
                  Container(
                    width: 90.w,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: accountTypes[accountType].color,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10))),
                    child: Center(
                        child: Text(
                      accountTypes[accountType].name,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: white),
                    )),
                  ),
                  Container(
                    width: 90.w,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[200]!),
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10))),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 60.w,
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom:
                                          BorderSide(color: Colors.grey[200]!),
                                      right: BorderSide(
                                          color: Colors.grey[200]!))),
                              child: Text(
                                'Incentives',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                              ),
                            ),
                            Container(
                                width: 60.w,
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey[200]!),
                                        right: BorderSide(
                                            color: Colors.grey[200]!))),
                                child: Text(
                                  'Offers',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                )),
                            Container(
                                width: 60.w,
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey[200]!),
                                        right: BorderSide(
                                            color: Colors.grey[200]!))),
                                child: Text(
                                  'Priority of requests',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                )),
                            Container(
                                width: 60.w,
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    border: Border(
                                        right: BorderSide(
                                            color: Colors.grey[200]!))),
                                child: Text(
                                  'Lowest Commision',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                ))
                          ],
                        ),
                        VerticalDivider(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Tick(tick: accountTypes[accountType].incentives),
                            Tick(tick: accountTypes[accountType].offers),
                            Tick(
                                tick: accountTypes[accountType]
                                    .priorityOfRequest),
                            Tick(
                                tick:
                                    accountTypes[accountType].lowestCommission)
                          ],
                        )
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ));
  }
}
