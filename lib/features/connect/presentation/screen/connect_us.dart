import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';
import 'package:url_launcher/url_launcher.dart';

class ConnectUs extends StatelessWidget {
  const ConnectUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Connect Us'),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Gap(
                  h: 30,
                ),
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      color: primaryColorLight,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Icon(
                        Icons.share,
                        size: 52,
                        color: primaryColorDark,
                      ),
                    ),
                  ),
                ),
                Gap(
                  h: 40,
                ),
                Divider(
                  indent: 16,
                ),
                Gap(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            shareToWhatsApp('check out this app: link');
                          },
                          child: Container(
                              width: 16.w,
                              height: 8.h,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: SvgPicture.asset(whatsapp)),
                        ),
                        Gap(
                          h: 4,
                        ),
                        Text('Whatsapp',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontSize: 8, fontWeight: FontWeight.bold))
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            shareToTelegram('check out this app: link');
                          },
                          child: Container(
                              width: 16.w,
                              height: 8.h,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: SvgPicture.asset(telegram)),
                        ),
                        Gap(
                          h: 4,
                        ),
                        Text('Telegram',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontSize: 8, fontWeight: FontWeight.bold))
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Container(
                              width: 16.w,
                              height: 8.h,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: SvgPicture.asset(signal)),
                        ),
                        Gap(
                          h: 4,
                        ),
                        Text('Signal',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontSize: 8, fontWeight: FontWeight.bold))
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Container(
                              width: 16.w,
                              height: 8.h,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: SvgPicture.asset(instagram)),
                        ),
                        Gap(
                          h: 4,
                        ),
                        Text('Instagram',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontSize: 8, fontWeight: FontWeight.bold))
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Method for sharing to WhatsApp
void shareToWhatsApp(String message) async {
  var whatsappUrl = Uri.parse("whatsapp://send?text=$message");
  if (await canLaunchUrl(whatsappUrl)) {
    await launchUrl(whatsappUrl);
  } else {
    throw 'Could not launch $whatsappUrl';
  }
}

// Method for sharing to Telegram
void shareToTelegram(String message) async {
  var telegramUrl = Uri.parse("tg://msg?text=$message");
  if (await canLaunchUrl(telegramUrl)) {
    await launchUrl(telegramUrl);
  } else {
    throw 'Could not launch $telegramUrl';
  }
}

// Method for sharing to Signal
void shareToSignal(String message) async {
  var signalUrl = Uri.parse("sgnl://compose?text=$message");
  if (await canLaunchUrl(signalUrl)) {
    await launchUrl(signalUrl);
  } else {
    throw 'Could not launch $signalUrl';
  }
}

// Method for sharing to Instagram
void shareToInstagram(String message) async {
  var instagramUrl = Uri.parse("instagram://camera?caption=$message");
  if (await canLaunchUrl(instagramUrl)) {
    await launchUrl(instagramUrl);
  } else {
    throw 'Could not launch $instagramUrl';
  }
}
