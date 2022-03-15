import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';

import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../widgets/service_card.dart';

class Services extends StatefulWidget {
  const Services({Key? key}) : super(key: key);

  @override
  _ServicesState createState() => _ServicesState();
}

class _ServicesState extends State<Services> {
  bool prebookingEnabled = false;

  void _toggle() {
    setState(() {
      prebookingEnabled = !prebookingEnabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Gap(w: 5.w),
                  IconButton(
                    icon: Icon(Icons.cancel,
                        size: 40, color: black.withOpacity(0.2)),
                    onPressed: () {
                      context.pop(false);
                    },
                  ),
                  Gap(w: 22.w),
                  Text(
                    "Services",
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ],
              ),
              const Gap(),
              Container(
                padding: const EdgeInsets.all(10),
                width: MediaQuery.of(context).size.width * 0.6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: black.withOpacity(0.1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: <Widget>[
                    Text(
                      'Prebooking',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Transform.scale(
                      scale: 1.3,
                      child: Switch(
                        value: prebookingEnabled,
                        trackOutlineColor: MaterialStateProperty.all(
                          prebookingEnabled
                              ? primaryColor
                              : black.withOpacity(0.1),
                        ),
                        thumbColor: MaterialStateProperty.all(Colors.white),
                        activeColor: primaryColor,
                        inactiveThumbColor: Colors.black.withOpacity(0.4),
                        inactiveTrackColor:
                            const Color.fromARGB(255, 225, 225, 225),
                        onChanged: (_) => _toggle(),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(),
              ServiceCard(
                  text: "Priority",
                  leading: Transform.scale(
                      scale: 3.5,
                      child: Image.asset(
                        priorityCar,
                        width: 20,
                        height: 20,
                      )),
                  onChanged: (value) {}),
              ServiceCard(
                  text: "Smart",
                  leading: Transform.scale(
                      scale: 3.5,
                      child: Image.asset(
                        smartCar,
                        width: 20,
                        height: 20,
                      )),
                  onChanged: (value) {}),
              ServiceCard(
                  text: "Deluxe",
                  leading: Transform.scale(
                      scale: 3.2,
                      child: Image.asset(
                        deluxeCar,
                        width: 20,
                        height: 20,
                      )),
                  onChanged: (value) {}),
              ServiceCard(
                  text: "AirPort",
                  leading: Transform.scale(
                      scale: 2.2,
                      child: Image.asset(
                        airPortIcon,
                        width: 20,
                        height: 20,
                      )),
                  onChanged: (value) {}),
              ServiceCard(
                  text: "Border Cross",
                  leading: Transform.scale(
                      scale: 3.8,
                      child: Image.asset(borderCrossingIcon,
                          width: 20, height: 20)),
                  onChanged: (value) {}),
              const Gap(),
              CustomButton(
                  buttonText: "Startup",
                  borderRadius: 12,
                  onPressed: () {
                    context.pop(true);
                  },
                  width: 50.w),
            ],
          ),
        ),
      ),
    );
  }
}
