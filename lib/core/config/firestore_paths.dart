class FirestoreCollections {
  static const medicalUsers = 'mUsers';
  static const appointments = 'appointment';

  FirestoreCollections._();
}

class MedicalUserFields {
  static const uid = 'uid';
  static const email = 'email';
  static const name = 'name';
  static const nric = 'nric';
  static const post = 'post';
  static const dept = 'dept';
  static const hosp = 'hosp';
  static const street = 'street';
  static const city = 'city';
  static const postcode = 'postcode';
  static const state = 'state';
  static const country = 'country';
  static const appointmentIds = 'Appointment';

  MedicalUserFields._();
}

class AppointmentFields {
  static const uid = 'uid';
  static const title = 'title';
  static const details = 'details';
  static const medicalUser = 'muser';
  static const patientUser = 'puser';
  static const day = 'day';
  static const month = 'month';
  static const year = 'year';
  static const hour = 'hour';
  static const minute = 'min';

  AppointmentFields._();
}
