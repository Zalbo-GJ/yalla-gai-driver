import 'package:yalla_gai_driver/features/supervisor/presentation/domain/entity/supervisor.dart';

class Neighbourhood {
  final String location;
  final String name;
  final List<Supervisor> supervisors;

  Neighbourhood({
    required this.location,
    required this.name,
    required this.supervisors,
  });
}
