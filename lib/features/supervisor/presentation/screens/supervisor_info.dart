import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/phone_url_luncher.dart';
import 'package:yalla_gai_driver/features/booking/presentation/widgets/circle_button_with_icon.dart';
import 'package:yalla_gai_driver/features/supervisor/presentation/domain/entity/neighbourhood.dart';
import 'package:yalla_gai_driver/features/supervisor/presentation/domain/entity/supervisor.dart';
import 'package:yalla_gai_driver/features/supervisor/presentation/widgets/circle.dart';
import '../../../../core/shared_widgets/custom_app_bar.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/images.dart';

class SupervisorsInfo extends StatefulWidget {
  const SupervisorsInfo({Key? key}) : super(key: key);

  @override
  _SupervisorsInfoState createState() => _SupervisorsInfoState();
}

class _SupervisorsInfoState extends State<SupervisorsInfo> {
  String location = '';

  @override
  Widget build(BuildContext context) {
    final supervisors = [
      Supervisor(
          name: 'Ahmed Al - Ali Mawitas',
          image:
              'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
          phone: '+2519616802'),
      Supervisor(
          name: 'Nuci Avera',
          image:
              'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
          phone: '+2519616802'),
      Supervisor(
          name: 'Nicolo Acid',
          image:
              'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
          phone: '+2519616802')
    ];
    final neighbourhoods = [
      Neighbourhood(
          location: 'Irbid',
          name: 'Al - Awda Neighbourhood',
          supervisors: supervisors),
      Neighbourhood(
          location: 'Irbid',
          name: 'Al - Awda Neighbourhood',
          supervisors: supervisors)
    ];

    final cities = ["Irbid", "Amman", "Zarqa", "Ajloun", "Mafraq", "Karak"];
    return Scaffold(
        appBar: CustomAppBar(
          onBackButtonPressed: () {
            context.go(path.home);
          },
          title: 'Supervisors Info',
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
                      transitionDuration: const Duration(milliseconds: 100),
                      pageBuilder: (ctx, anim1, anim2) => AlertDialog(
                        content: SizedBox(
                          height: MediaQuery.of(context).size.height *
                              0.5, // This line limits the height of the dialog to 80% of the screen height
                          child: Column(
                            children: [
                              Text("Select City",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                              Divider(),
                              SizedBox(
                                height: 400,
                                width: 600,
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  separatorBuilder:
                                      (BuildContext context, int index) =>
                                          const Divider(),
                                  itemCount: cities.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return ListTile(
                                      leading: const Icon(Icons.location_on),
                                      title: Text(
                                        cities[index],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                      ),
                                      onTap: () {
                                        setState(() {
                                          location = cities[index];
                                        });
                                        context
                                            .pop(); // This line closes the dialog
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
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
                  child: Container(
                      padding: EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.location_on),
                          Text(location.isNotEmpty ? location : 'Select City',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300)),
                          Icon(Icons.keyboard_arrow_down)
                        ],
                      )),
                ),
              ),
              Gap(
                h: 40,
              ),
              location.isNotEmpty
                  ? Flexible(
                      child: ListView.separated(
                        separatorBuilder: (BuildContext context, int index) =>
                            const Gap(
                          h: 40,
                        ),
                        itemCount: neighbourhoods.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Supervisors(
                              neighbourhood: neighbourhoods[index].name,
                              location: neighbourhoods[index].location,
                              supervisors: neighbourhoods[index].supervisors);
                        },
                      ),
                    )
                  : Container(),
            ],
          ),
        ));
  }
}

class Supervisors extends StatelessWidget {
  final String neighbourhood;
  final String location;
  final List<Supervisor> supervisors;

  const Supervisors(
      {super.key,
      required this.neighbourhood,
      required this.location,
      required this.supervisors});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Column(
          children: <Widget>[
            Row(
              children: [
                RandomColorCircle(letter: 'A'),
                Gap(w: 5),
                VerticalDivider(),
                Gap(w: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 60.w,
                      child: Text(neighbourhood,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                                  fontSize: 16, fontWeight: FontWeight.w400)),
                    ),
                    Opacity(
                      opacity: 0.6,
                      child: Row(
                        children: [
                          Icon(Icons.location_on),
                          Gap(
                            w: 10,
                          ),
                          Text(location,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300))
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
            Gap(),
            Divider(),
            Gap(),
            Column(
              children: supervisors.map((supervisor) {
                return Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                  radius: 4.h,
                                  backgroundImage:
                                      NetworkImage(supervisor.image)),
                              Gap(w: 20),
                              SizedBox(
                                width: 40.w,
                                child: Text(
                                  supervisor.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          CircleButton(
                              icon: Icons.phone_in_talk_sharp,
                              backgroundColor: primaryColor,
                              onTap: () {
                                callPhoneNumber(supervisor.phone);
                              }),
                        ]),
                    Gap()
                  ],
                );
              }).toList(),
            )
          ],
        ));
  }
}
