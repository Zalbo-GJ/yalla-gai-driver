import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/shared_widgets/custom_divider.dart';
import '../../../../core/utils/colors.dart';

class TransactionCard extends StatelessWidget {
  bool isSent;
  TransactionCard({super.key, this.isSent = true});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
            width: MediaQuery.sizeOf(context).width * 0.8,
            padding: const EdgeInsets.all(10),
            height: 15.h,
            decoration: BoxDecoration(
                color: primaryColorDark.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("24 Sep 2023  21:00:32",
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 12)),
                const CustomDivider(indent : 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("0.04 JOD",
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge!
                            .copyWith(fontWeight: FontWeight.bold)),
                    Container(width: 1, height: 40, color: grey),
                    !isSent
                        ? const Icon(Icons.arrow_circle_down_rounded,
                            color: Colors.red, size: 40)
                        : const Icon(Icons.arrow_circle_up_rounded,
                            color: primaryColor, size: 40),
                    Text("0.04 JOD",
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.bold,
                            ))
                  ],
                )
              ],
            )),
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            width: 28.w,
            height: 5.h,
            decoration: BoxDecoration(
                color: primaryColorDark,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12))),
            child: Center(
                child: Text("#124452",
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(fontWeight: FontWeight.bold, color: white))),
          ),
        ),
      ],
    );
  }
}
