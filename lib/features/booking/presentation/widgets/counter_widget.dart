import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';

import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import 'swipe_button.dart';
import 'wave_painter.dart';

class CounterWidget extends StatefulWidget {
  const CounterWidget({Key? key}) : super(key: key);

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  var started = false;
  var finished = false;
  var fareOrText = "Start";
  late DateTime startTime;
  late DateTime endTime;
  late Duration elapsedTime;
  late Timer timer;
  late Timer pricer;

  late ValueNotifier<Duration> elapsedTimeNotifier;
  late ValueNotifier<double> priceChangeNotifier;

  @override
  void initState() {
    super.initState();
    startTime = DateTime.now();
    elapsedTime = Duration.zero;
    elapsedTimeNotifier = ValueNotifier<Duration>(elapsedTime);
    timer = Timer.periodic(Duration(seconds: 1), _updateElapsedTime);
    pricer = Timer.periodic(Duration(seconds: 1), _updatePriceChangeNotifier);

    priceChangeNotifier = ValueNotifier<double>(0);
  }

  @override
  void dispose() {
    super.dispose();
    timer.cancel();
    pricer.cancel();
    priceChangeNotifier.dispose();
    elapsedTimeNotifier.dispose();
  }

  void _updateElapsedTime(Timer t) {
    final newElapsedTime = DateTime.now().difference(startTime);
    elapsedTimeNotifier.value = newElapsedTime;
  }

  void _updatePriceChangeNotifier(Timer t) {
    final newElapsedTime = DateTime.now().difference(startTime);

    final newPrice = newElapsedTime.inSeconds * 0.001;

    priceChangeNotifier.value = newPrice;
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));

    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: MediaQuery.of(context).size.height *
              (started || finished ? 0.7 : 0.5),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          width: MediaQuery.of(context).size.width * 0.88,
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.only(top: 20),
                      child: InkWell(
                        onTap: () => context.pop(),
                        child: Icon(
                          Icons.cancel,
                          size: 30,
                          color: Colors.grey[400],
                        ),
                      ),
                    ),
                  ],
                ),
                Transform.scale(scale: 0.8, child: Image.asset(counterIcon)),
                Text("Counter",
                    style: textTheme.bodyLarge!
                        .copyWith(fontWeight: FontWeight.bold)),
                const Gap(),
                const Divider(),
                const Gap(),
                if (started || finished)
                  ValueListenableBuilder<Duration>(
                    valueListenable: elapsedTimeNotifier,
                    builder: (context, value, child) {
                      return Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              '${finished ? "" : "Start "} Time: ${formatDuration(value)}',
                              style: textTheme.bodyText2!.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            ValueListenableBuilder<double>(
                                valueListenable: priceChangeNotifier,
                                builder: (context, value, child) {
                                  return Text(
                                    'Price : ${roundDown(value)} JOD',
                                    style: textTheme.bodySmall!.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    },
                  ),
                if (started || finished) Gap(h: 4.h),
                startCircle(textTheme),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget startCircle(TextTheme textTheme) {
    return Column(
      children: [
        (!started || finished)
            ? InkWell(
                onTap: () {
                  setState(() {
                    started = !finished;
                  });
                },
                child: CircleAvatar(
                  minRadius: 65,
                  backgroundColor: primaryColor,
                  child: Text(
                      fareOrText == "Start" ? fareOrText : "$fareOrText JOD",
                      style: textTheme.bodyLarge!.copyWith(color: white)),
                ),
              )
            : Ripples(
                color: primaryColor.withOpacity(0.3),
                isCircle: true,
                child: CircleAvatar(
                  minRadius: 65,
                  maxRadius: 65,
                  backgroundColor: primaryColor,
                  child: ValueListenableBuilder<double>(
                      valueListenable: priceChangeNotifier,
                      builder: (context, value, child) {
                        return Text("+${roundDown(value)} JOD",
                            style: textTheme.displayMedium!
                                .copyWith(color: white));
                      }),
                ),
              ),
        const Gap(),
        const Gap(),
        if (started)
          CustomSwipeButton(text: "End Counter",onSwipe: () {
            setState(() {
              started = false;
              finished = true;
              fareOrText = roundDown(priceChangeNotifier.value);
              timer.cancel();
              pricer.cancel();
            });
          }),
        if (finished)
          CustomButton(
              borderRadius: 12,
// height: 5.h,
              buttonText: "The price fare was $fareOrText JOD",
              onPressed: () {})
      ],
    );
  }

  String roundDown(double price) {
    String roundedPrice = price.toStringAsFixed(2);
    return roundedPrice;
  }
}
