import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hmd_system/core/config/firestore_paths.dart';
import 'package:hmd_system/core/errors/app_error.dart';
import 'package:hmd_system/core/errors/app_result.dart';
import 'package:hmd_system/core/logging/app_logger.dart';
import 'package:hmd_system/features/appointments/domain/appointment.dart';
import 'package:hmd_system/features/profile/domain/medical_user.dart';

abstract class AppointmentRepository {
  Future<AppResult<List<Appointment>>> listAppointmentsForCurrentUser();
}

class FirebaseAppointmentRepository implements AppointmentRepository {
  FirebaseAppointmentRepository({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  @override
  Future<AppResult<List<Appointment>>> listAppointmentsForCurrentUser() async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return AppResult<List<Appointment>>.failure(AppError.authRequired);
    }

    try {
      final userSnapshot = await _firestore
          .collection(FirestoreCollections.medicalUsers)
          .doc(currentUser.uid)
          .get();

      final medicalUser = MedicalUser.fromMap(userSnapshot.data());
      if (medicalUser.appointmentIds.isEmpty) {
        return AppResult<List<Appointment>>.success(<Appointment>[]);
      }

      final appointments = <Appointment>[];
      for (final appointmentId in medicalUser.appointmentIds) {
        final appointmentSnapshot = await _firestore
            .collection(FirestoreCollections.appointments)
            .doc(appointmentId)
            .get();
        if (appointmentSnapshot.exists) {
          appointments.add(Appointment.fromMap(appointmentSnapshot.data()));
        }
      }

      return AppResult<List<Appointment>>.success(appointments);
    } on FirebaseException catch (error) {
      AppLogger.warn('Appointment list read failed: ${error.code}');
      return AppResult<List<Appointment>>.failure(AppError.unknown);
    } catch (error) {
      AppLogger.error('Unexpected appointment list read failure: $error');
      return AppResult<List<Appointment>>.failure(AppError.unknown);
    }
  }
}
