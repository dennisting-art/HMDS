import 'package:hmd_system/core/config/firestore_paths.dart';

class Appointment {
  final String uid;
  final String title;
  final String details;
  final String medicalUserId;
  final String patientUserId;
  final String day;
  final String month;
  final String year;
  final String hour;
  final String minute;

  const Appointment({
    this.uid = '',
    this.title = '',
    this.details = '',
    this.medicalUserId = '',
    this.patientUserId = '',
    this.day = '',
    this.month = '',
    this.year = '',
    this.hour = '',
    this.minute = '',
  });

  factory Appointment.fromMap(Map<String, dynamic>? map) {
    final data = map ?? <String, dynamic>{};
    return Appointment(
      uid: _readString(data, AppointmentFields.uid),
      title: _readString(data, AppointmentFields.title),
      details: _readString(data, AppointmentFields.details),
      medicalUserId: _readString(data, AppointmentFields.medicalUser),
      patientUserId: _readString(data, AppointmentFields.patientUser),
      day: _readString(data, AppointmentFields.day),
      month: _readString(data, AppointmentFields.month),
      year: _readString(data, AppointmentFields.year),
      hour: _readString(data, AppointmentFields.hour),
      minute: _readString(data, AppointmentFields.minute),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      AppointmentFields.uid: uid,
      AppointmentFields.title: title,
      AppointmentFields.details: details,
      AppointmentFields.medicalUser: medicalUserId,
      AppointmentFields.patientUser: patientUserId,
      AppointmentFields.day: day,
      AppointmentFields.month: month,
      AppointmentFields.year: year,
      AppointmentFields.hour: hour,
      AppointmentFields.minute: minute,
    };
  }

  static String _readString(Map<String, dynamic> data, String key) {
    final value = data[key];
    return value == null ? '' : value.toString();
  }
}
