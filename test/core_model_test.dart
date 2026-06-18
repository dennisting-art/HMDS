import 'package:flutter_test/flutter_test.dart';
import 'package:hmd_system/core/validation/app_validators.dart';
import 'package:hmd_system/features/appointments/domain/appointment.dart';
import 'package:hmd_system/features/profile/domain/medical_user.dart';

void main() {
  group('AppValidators', () {
    test('validates email format', () {
      expect(AppValidators.email('doctor@example.com'), isNull);
      expect(AppValidators.email('invalid-email'), isNotNull);
    });

    test('validates password length', () {
      expect(AppValidators.password('123456'), isNull);
      expect(AppValidators.password('123'), isNotNull);
    });

    test('validates NRIC as 12 digits', () {
      expect(AppValidators.nric('990101011234'), isNull);
      expect(AppValidators.nric('990101-01-1234'), isNotNull);
    });
  });

  group('MedicalUser', () {
    test('maps missing optional fields to safe defaults', () {
      final user = MedicalUser.fromMap({
        'uid': 'user-1',
        'email': 'doctor@example.com',
        'name': 'Doctor',
        'nric': '990101011234',
      });

      expect(user.uid, 'user-1');
      expect(user.post, '');
      expect(user.appointmentIds, isEmpty);
    });

    test('preserves existing Firestore field names', () {
      final user = MedicalUser(
        uid: 'user-1',
        email: 'doctor@example.com',
        name: 'Doctor',
        nric: '990101011234',
        appointmentIds: const ['appointment-1'],
      );

      final map = user.toMap();

      expect(map['uid'], 'user-1');
      expect(map['Appointment'], ['appointment-1']);
    });
  });

  group('Appointment', () {
    test('maps missing optional fields to safe defaults', () {
      final appointment = Appointment.fromMap({
        'uid': 'appointment-1',
        'title': 'Checkup',
      });

      expect(appointment.uid, 'appointment-1');
      expect(appointment.title, 'Checkup');
      expect(appointment.details, '');
    });
  });
}
