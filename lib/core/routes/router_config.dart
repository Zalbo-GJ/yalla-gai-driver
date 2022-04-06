import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yalla_gai_driver/features/account_type/presentation/screen/account_type_detail.dart';
import 'package:yalla_gai_driver/features/account_type/presentation/screen/account_types.dart';
import 'package:yalla_gai_driver/features/connect/presentation/screen/connect_us.dart';
import 'package:yalla_gai_driver/features/notification/presentation/screen/notifications.dart';
import 'package:yalla_gai_driver/features/notification/presentation/screen/notifications.dart';
import 'package:yalla_gai_driver/features/offer/presentation/screen/offers.dart';
import 'package:yalla_gai_driver/features/requests/presentation/screen/requests.dart';
import 'package:yalla_gai_driver/features/suggestions/presentation/screen/suggestions_complaints.dart';
import 'package:yalla_gai_driver/features/suggestions/presentation/screen/suggestions_complaints.dart';
import 'package:yalla_gai_driver/features/supervisor/presentation/screens/supervisor_info.dart';
import '../../features/authentication/presentation/screen/choose_mode.dart';
import '../../features/authentication/presentation/screen/forgot_password.dart';
import '../../features/authentication/presentation/screen/reset_password.dart';
import '../../features/authentication/presentation/screen/sign_up.dart';
import '../../features/booking/presentation/screens/accept_ride.dart';
import '../../features/booking/presentation/screens/add_card.dart';
import '../../features/booking/presentation/screens/confirm_page.dart';
import '../../features/booking/presentation/screens/driver_details.dart';
import '../../features/booking/presentation/screens/pick_up_added.dart';
import '../../features/booking/presentation/screens/home.dart';
import '../../features/booking/presentation/screens/ride_request.dart';
import '../../features/booking/presentation/screens/services.dart';
import '../../features/booking/presentation/screens/trip_started.dart';
import '../../features/profile/presentation/screen/profile_fill.dart';
import '../../features/profile/presentation/screen/tasks.dart';
import '../../features/setting/presentation/screens/date_and_distance.dart';
import '../../features/setting/presentation/screens/language.dart';
import '../../features/setting/presentation/screens/phone_number.dart';
import '../../features/setting/presentation/screens/privacy_policy.dart';
import '../../features/setting/presentation/screens/rules_and_terms.dart';
import '../../features/setting/presentation/screens/setting.dart';
import '../../features/setting/presentation/screens/terms_and_conditions.dart';
import '../../features/wallet/presentation/screens/wallet.dart';
import '../../features/wallet/presentation/screens/wallet_send.dart';
import '../../features/wallet/presentation/screens/wallet_send_payment.dart';
import '../../features/wallet/presentation/screens/wallet_top_up.dart';
import '../../features/wallet/presentation/screens/wallet_top_up_payment.dart';
import '../../features/wallet/presentation/screens/wallet_top_up_total.dart';

import '../../features/authentication/presentation/screen/login_screen.dart';
import '../../features/authentication/presentation/screen/onboarding.dart';
import '../../features/authentication/presentation/screen/otp_screen.dart';
import '../../features/authentication/presentation/screen/set_profile.dart';
import '../../features/authentication/presentation/screen/splash_screen.dart';
import '../../features/authentication/presentation/screen/welcom_screen.dart';
import '../../features/booking/presentation/screens/car_detail.dart';
import '../../features/booking/presentation/screens/chat.dart';
import '../../features/booking/presentation/screens/pick_location.dart';

import '../../features/profile/presentation/screen/emergency_contact.dart';
import '../../features/setting/presentation/screens/notifications.dart';
import '../utils/theme.dart';
import 'paths.dart' as path;

class AppRouter extends StatelessWidget {
  late final GoRouter _router;

  AppRouter({Key? key}) : super(key: key) {
    _router = GoRouter(
      initialLocation: path.splash,
      routes: <GoRoute>[
        GoRoute(
          path: path.splash,
          builder: (BuildContext context, GoRouterState state) =>
              SplashScreen(),
        ),
        GoRoute(
          path: path.onboarding,
          builder: (BuildContext context, GoRouterState state) => Onboarding(),
        ),
        GoRoute(
          path: path.welcome,
          builder: (BuildContext context, GoRouterState state) => WelcomePage(),
        ),
        GoRoute(
          path: path.login,
          builder: (BuildContext context, GoRouterState state) => LoginPage(),
        ),
        GoRoute(
          path: path.signUp,
          builder: (BuildContext context, GoRouterState state) => SignUpPage(),
        ),
        GoRoute(
          path: path.editProfile,
          builder: (BuildContext context, GoRouterState state) => SetProfile(),
        ),
        GoRoute(
          path: path.otp,
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>;
            return OTPScreen(
                phoneNumber: extra['phoneNumber'],
                isForgotPassword: extra['isForgotPassword'] ?? false);
          },
        ),
        GoRoute(
          path: path.forgotPassword,
          builder: (BuildContext context, GoRouterState state) =>
              ForgotPassword(),
        ),
        GoRoute(
          path: path.resetPassword,
          builder: (BuildContext context, GoRouterState state) =>
              ResetPassword(),
        ),
        GoRoute(
          path: path.chooseMode,
          builder: (BuildContext context, GoRouterState state) => ChooseMode(),
        ),
        GoRoute(
          path: path.setProfile,
          builder: (BuildContext context, GoRouterState state) => SetProfile(),
        ),
        GoRoute(
          path: path.home,
          builder: (BuildContext context, GoRouterState state) => DriverHome(),
        ),
        GoRoute(
            path: path.pickLocation,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return PickLocation(
                  dropOff: extra['dropOff'] ?? false,
                  source: extra['source'],
                  destination: extra['destination']);
            }),
        GoRoute(
            path: path.pickUpAdded,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return PickUpAdded(
                source: extra['source'],
                destination: extra['destination'],
              );
            }),

        GoRoute(
          path: path.addCard,
          builder: (BuildContext context, GoRouterState state) => AddCard(),
        ),
        GoRoute(
          path: path.wallet,
          builder: (BuildContext context, GoRouterState state) => Wallet(),
        ),
        GoRoute(
          path: path.walletTopUp,
          builder: (BuildContext context, GoRouterState state) => WalletTopUp(),
        ),
        GoRoute(
          path: path.walletTopUpTotal,
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, int>;
            return WalletTopUpTotal(topUpAmount: extra['topUpAmount']!);
          },
        ),
        GoRoute(
            path: path.walletTopUpPayment,
            builder: (BuildContext context, GoRouterState state) =>
                WalletTopUpPayment()),
        GoRoute(
          path: path.walletSend,
          builder: (BuildContext context, GoRouterState state) => WalletSend(),
        ),
        GoRoute(
            path: path.walletSendPayment,
            builder: (BuildContext context, GoRouterState state) =>
                WalletSendPayment()),
        GoRoute(
            path: path.setting,
            builder: (BuildContext context, GoRouterState state) {
              return const SettingsPage();
            }),
        GoRoute(
            path: path.changePhoneNumber,
            builder: (BuildContext context, GoRouterState state) {
              return ChangePhoneNumber();
            }),
        GoRoute(
            path: path.languageSetting,
            builder: (BuildContext context, GoRouterState state) {
              return ChangeLanguage();
            }),
        GoRoute(
            path: path.dateAndDistanceSetting,
            builder: (BuildContext context, GoRouterState state) {
              return DateAndDistance();
            }),
        GoRoute(
            path: path.rulesAndTerms,
            builder: (BuildContext context, GoRouterState state) {
              return RulesAndTerms();
            }),
        GoRoute(
            path: path.privacyPolicy,
            builder: (BuildContext context, GoRouterState state) {
              return PrivacyPolicy();
            }),
        GoRoute(
            path: path.termsAndConditions,
            builder: (BuildContext context, GoRouterState state) {
              return TermsAndConditions();
            }),
        GoRoute(
          path: path.carDetail,
          builder: (BuildContext context, GoRouterState state) => CarDetail(),
        ),
        GoRoute(
            path: path.confirmBooking,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return ConfirmBooking(
                  source: extra['source'], destination: extra['destination']);
            }),
        
        GoRoute(
          path: path.notification,
          builder: (BuildContext context, GoRouterState state) =>
              Notifications(),
        ),
        // GoRoute(
        //   path: path.address,
        //   builder: (BuildContext context, GoRouterState state) => Address(),
        // ),
        // GoRoute(
        //   path: path.addAddress,
        //   builder: (BuildContext context, GoRouterState state) => AddAddress(),
        // ),
        GoRoute(
          path: path.emergencyContact,
          builder: (BuildContext context, GoRouterState state) =>
              EmergencyContact(),
        ),

        GoRoute(
          path: path.chat,
          builder: (BuildContext context, GoRouterState state) => Chat(),
        ),
        GoRoute(
          path: path.driverDetails,
          builder: (BuildContext context, GoRouterState state) =>
              DriverDetails(),
        ),
        GoRoute(
          path: path.connectUs,
          builder: (BuildContext context, GoRouterState state) => ConnectUs(),
        ),
        GoRoute(
          path: path.offers,
          builder: (BuildContext context, GoRouterState state) => Offers(),
        ),
        GoRoute(
          path: path.accountType,
          builder: (BuildContext context, GoRouterState state) =>
              AccountTypes(),
        ),
        GoRoute(
          path: path.accountTypeDetail,
          builder: (BuildContext context, GoRouterState state) =>
              AccountTypeDetail(),
        ),
        GoRoute(
          path: path.supervisor,
          builder: (BuildContext context, GoRouterState state) =>
              SupervisorsInfo(),
        ),
        GoRoute(
            path: path.newRideRequest,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return NewRideRequest(
                request: extra['rideRequest'],
              );
            }),
        GoRoute(
            path: path.acceptRide,
            builder: (BuildContext context, GoRouterState state) {
              return AcceptRide();
            }),
        GoRoute(
            path: path.tripStarted,
            builder: (BuildContext context, GoRouterState state) {
              return TripStarted();
            }),
        GoRoute(
          path: path.suggestionsAndComplaints,
          builder: (BuildContext context, GoRouterState state) =>
              SuggestionsPage(),
        ),
        GoRoute(
          path: path.suggestionsAndComplaints,
          builder: (BuildContext context, GoRouterState state) =>
              SuggestionsPage(),
        ),
        GoRoute(
          path: path.suggestionsAndComplaints,
          builder: (BuildContext context, GoRouterState state) =>
              SuggestionsPage(),
        ),
        GoRoute(
          path: path.services,
          builder: (BuildContext context, GoRouterState state) => Services(),
        ),
        GoRoute(
          path: path.requests,
          builder: (BuildContext context, GoRouterState state) => Requests(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routeInformationProvider: _router.routeInformationProvider,
      routeInformationParser: _router.routeInformationParser,
      routerDelegate: _router.routerDelegate,
      theme: appTheme);
}
