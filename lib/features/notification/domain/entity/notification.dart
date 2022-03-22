import 'package:google_maps_webservice/directions.dart';

class NotificationMessage {
  final String type;
  final String message;
  final String time;

  const NotificationMessage(
      {required this.type, required this.message, required this.time});
}
