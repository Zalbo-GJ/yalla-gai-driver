import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_divider.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../../booking/presentation/widgets/custom_drawer.dart';
import '../../../../core/utils/images.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/routes/paths.dart' as path;
import '../widgets/transaction_card.dart';
import '../widgets/wallet_app_bar.dart';

class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        drawerScrimColor: Colors.transparent,
        drawer: CustomDrawer(),
        body: ScaffoldBody());
  }
}

class ScaffoldBody extends StatefulWidget {
  ScaffoldBody({super.key});

  @override
  State<ScaffoldBody> createState() => _ScaffoldBodyState();
}

class _ScaffoldBodyState extends State<ScaffoldBody> {
  bool isSent = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            WalletAppBar(),
            Stack(
              children: [
                SvgPicture.asset(
                  height: 236,
                  width: 158,
                  walletTicket,
                ),
                Positioned(
                  bottom: 8.h,
                  left: 16.w,
                  child: Text(
                    "0 JOD",
                    selectionColor: white,
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                        color: white),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomButton(
                    buttonText: "Send",
                    borderRadius: 10,
                    height: 6.h,
                    width: 40.w,
                    color: primaryColorDark,
                    onPressed: () {
                      context.push(path.walletSend, extra: {"dropOff": false});
                    }),
                SizedBox(height: 8.0),
                CustomButton(
                    borderOnly: true,
                    buttonText: "Top Up",
                    borderRadius: 10,
                    height: 6.h,
                    width: 40.w,
                    onPressed: () {
                      context.push(path.walletTopUp, extra: {"dropOff": false});
                    }),
              ],
            ),
            const Gap(),
            CustomDivider(),
            const Gap(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomButton(
                    borderOnly: isSent ? false : true,
                    buttonText: "Sent",
                    borderRadius: 12,
                    height: 6.h,
                    width: 35.w,
                    onPressed: () {
                      setState(() {
                        isSent = !isSent;
                      });
                    }),
                SizedBox(height: 8.0),
                CustomButton(
                    buttonText: "Received",
                    borderOnly: isSent ? true : false,
                    borderRadius: 12,
                    height: 6.h,
                    width: 35.w,
                    onPressed: () {
                      setState(() {
                        isSent = !isSent;
                      });
                    }),
              ],
            ),
            const Gap(),
            CustomDivider(),
            ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TransactionCard(
                          isSent: index % 2 == 0 ? true : false),
                    ),
                  );
                },
                itemCount: 10)
          ]),
    ));
  }
}
