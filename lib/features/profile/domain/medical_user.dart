import 'package:hmd_system/core/config/firestore_paths.dart';

class MedicalUser {
  final String uid;
  final String email;
  final String name;
  final String nric;
  final String post;
  final String dept;
  final String hosp;
  final String street;
  final String city;
  final String postcode;
  final String state;
  final String country;
  final List<String> appointmentIds;

  const MedicalUser({
    required this.uid,
    required this.email,
    required this.name,
    required this.nric,
    this.post = '',
    this.dept = '',
    this.hosp = '',
    this.street = '',
    this.city = '',
    this.postcode = '',
    this.state = '',
    this.country = '',
    this.appointmentIds = const [],
  });

  factory MedicalUser.empty() {
    return const MedicalUser(
      uid: '',
      email: '',
      name: '',
      nric: '',
    );
  }

  factory MedicalUser.fromMap(Map<String, dynamic>? map) {
    final data = map ?? <String, dynamic>{};
    final rawAppointmentIds = data[MedicalUserFields.appointmentIds];

    return MedicalUser(
      uid: _readString(data, MedicalUserFields.uid),
      email: _readString(data, MedicalUserFields.email),
      name: _readString(data, MedicalUserFields.name),
      nric: _readString(data, MedicalUserFields.nric),
      post: _readString(data, MedicalUserFields.post),
      dept: _readString(data, MedicalUserFields.dept),
      hosp: _readString(data, MedicalUserFields.hosp),
      street: _readString(data, MedicalUserFields.street),
      city: _readString(data, MedicalUserFields.city),
      postcode: _readString(data, MedicalUserFields.postcode),
      state: _readString(data, MedicalUserFields.state),
      country: _readString(data, MedicalUserFields.country),
      appointmentIds: rawAppointmentIds is Iterable
          ? rawAppointmentIds.map((value) => value.toString()).toList()
          : const [],
    );
  }

  MedicalUser copyWith({
    String? uid,
    String? email,
    String? name,
    String? nric,
    String? post,
    String? dept,
    String? hosp,
    String? street,
    String? city,
    String? postcode,
    String? state,
    String? country,
    List<String>? appointmentIds,
  }) {
    return MedicalUser(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      nric: nric ?? this.nric,
      post: post ?? this.post,
      dept: dept ?? this.dept,
      hosp: hosp ?? this.hosp,
      street: street ?? this.street,
      city: city ?? this.city,
      postcode: postcode ?? this.postcode,
      state: state ?? this.state,
      country: country ?? this.country,
      appointmentIds: appointmentIds ?? this.appointmentIds,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      MedicalUserFields.uid: uid,
      MedicalUserFields.email: email,
      MedicalUserFields.name: name,
      MedicalUserFields.nric: nric,
      MedicalUserFields.post: post,
      MedicalUserFields.dept: dept,
      MedicalUserFields.hosp: hosp,
      MedicalUserFields.street: street,
      MedicalUserFields.city: city,
      MedicalUserFields.postcode: postcode,
      MedicalUserFields.state: state,
      MedicalUserFields.country: country,
      MedicalUserFields.appointmentIds: appointmentIds,
    };
  }

  static String _readString(Map<String, dynamic> data, String key) {
    final value = data[key];
    return value == null ? '' : value.toString();
  }
}
