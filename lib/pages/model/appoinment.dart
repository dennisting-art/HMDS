import 'package:hmd_system/features/appointments/domain/appointment.dart'
    as domain;

@Deprecated('Use Appointment from features/appointments/domain/appointment.dart.')
class Appointment {
  String? uid;
  String? title;
  String? details;
  String? muser;
  String? puser;
  String? day;
  String? month;
  String? year;
  String? hour;
  String? min;

  Appointment({
    this.uid,
    this.title,
    this.details,
    this.muser,
    this.puser,
    this.day,
    this.month,
    this.year,
    this.hour,
    this.min,
  });

  factory Appointment.fromMap(Map<String, dynamic>? map) {
    final appointment = domain.Appointment.fromMap(map);
    return Appointment(
      uid: appointment.uid,
      title: appointment.title,
      details: appointment.details,
      muser: appointment.medicalUserId,
      puser: appointment.patientUserId,
      day: appointment.day,
      month: appointment.month,
      year: appointment.year,
      hour: appointment.hour,
      min: appointment.minute,
    );
  }

  Map<String, dynamic> toMap() {
    return domain.Appointment(
      uid: uid ?? '',
      title: title ?? '',
      details: details ?? '',
      medicalUserId: muser ?? '',
      patientUserId: puser ?? '',
      day: day ?? '',
      month: month ?? '',
      year: year ?? '',
      hour: hour ?? '',
      minute: min ?? '',
    ).toMap();
  }
}
