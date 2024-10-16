import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/screens/appointment_screen.dart';
import 'package:automoto/services/Appointment/appointment_service.dart';

class ApointementRepository {
  final AppointmentService apiRdv = AppointmentService();

  Future<void> createRdv(Appointment data) async {
    await apiRdv.createAppoitment(data.toJson());
  }
}
