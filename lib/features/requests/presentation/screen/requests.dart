import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';
import 'package:yalla_gai_driver/features/requests/presentation/widgets/request.dart';

class Requests extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final requests = [
      RequestCard(
        user: 'David Garcia',
        requestID: '43892',
        userPhoto:
            'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
        date: DateTime.now(),
        fare: 0.04,
        yallaPercentage: 0.01,
        total: 0.03,
        destLat: 31.95022,
        destLng: 35.90850,
        startLat: 31.9503,
        startLng: 35.90150,
        paymentMode: 'CASH',
      ),
      RequestCard(
        user: 'David Garcia',
        requestID: '43892',
        userPhoto:
            'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
        date: DateTime.now(),
        fare: 0.04,
        yallaPercentage: 0.01,
        total: 0.03,
        destLat: 31.95022,
        destLng: 35.90850,
        startLat: 31.9503,
        startLng: 35.90150,
        paymentMode: 'CASH',
      ),
      RequestCard(
        user: 'David Garcia',
        requestID: '43892',
        userPhoto:
            'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
        date: DateTime.now(),
        fare: 0.04,
        yallaPercentage: 0.01,
        total: 0.03,
        destLat: 31.95022,
        destLng: 35.90850,
        startLat: 31.9503,
        startLng: 35.90150,
        paymentMode: 'CASH',
      ),
      RequestCard(
        user: 'David Garcia',
        requestID: '43892',
        userPhoto:
            'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
        date: DateTime.now(),
        fare: 0.04,
        yallaPercentage: 0.01,
        total: 0.03,
        destLat: 31.95022,
        destLng: 35.90850,
        startLat: 31.9503,
        startLng: 35.90150,
        paymentMode: 'CASH',
      ),
      RequestCard(
        user: 'David Garcia',
        requestID: '43892',
        userPhoto:
            'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
        date: DateTime.now(),
        fare: 0.04,
        yallaPercentage: 0.01,
        total: 0.03,
        destLat: 31.95022,
        destLng: 35.90850,
        startLat: 31.9503,
        startLng: 35.90150,
        paymentMode: 'CASH',
      ),
      RequestCard(
        user: 'David Garcia',
        requestID: '43892',
        userPhoto:
            'https://glider.ai/wp-content/uploads/call-center-supervisor-scaled.jpg',
        date: DateTime.now(),
        fare: 0.04,
        yallaPercentage: 0.01,
        total: 0.03,
        destLat: 31.95022,
        destLng: 35.90850,
        startLat: 31.9503,
        startLng: 35.90150,
        paymentMode: 'CASH',
      )
    ];
    return Scaffold(
      appBar: CustomAppBar(title: 'Requests'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Gap(),
            Container(
                width: 100.w,
                padding: EdgeInsets.only(left: 32, top: 8, bottom: 8),
                child: Text(
                  'Previous passengers',
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge!
                      .copyWith(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                )),
            Gap(),
            ...requests
                .map((request) => Column(
                      children: [request, Gap()],
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}
