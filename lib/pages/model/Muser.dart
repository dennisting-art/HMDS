import 'package:hmd_system/features/profile/domain/medical_user.dart';

@Deprecated('Use MedicalUser from features/profile/domain/medical_user.dart.')
class Muser {
  String? uid;
  String? email;
  String? name;
  String? nric;
  String? post;
  String? dept;
  String? hosp;
  String? street;
  String? city;
  String? postcode;
  String? state;
  String? country;

  Muser({
    this.uid,
    this.email,
    this.name,
    this.nric,
    this.post,
    this.dept,
    this.hosp,
    this.street,
    this.city,
    this.postcode,
    this.state,
    this.country,
  });

  factory Muser.fromMap(Map<String, dynamic>? map) {
    final user = MedicalUser.fromMap(map);
    return Muser(
      uid: user.uid,
      email: user.email,
      name: user.name,
      nric: user.nric,
      post: user.post,
      dept: user.dept,
      hosp: user.hosp,
      street: user.street,
      city: user.city,
      postcode: user.postcode,
      state: user.state,
      country: user.country,
    );
  }

  Map<String, dynamic> toMap() {
    return MedicalUser(
      uid: uid ?? '',
      email: email ?? '',
      name: name ?? '',
      nric: nric ?? '',
      post: post ?? '',
      dept: dept ?? '',
      hosp: hosp ?? '',
      street: street ?? '',
      city: city ?? '',
      postcode: postcode ?? '',
      state: state ?? '',
      country: country ?? '',
    ).toMap();
  }
}
