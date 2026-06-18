import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hmd_system/core/config/firestore_paths.dart';
import 'package:hmd_system/core/errors/app_error.dart';
import 'package:hmd_system/core/errors/app_result.dart';
import 'package:hmd_system/core/logging/app_logger.dart';
import 'package:hmd_system/features/profile/domain/medical_user.dart';

abstract class UserRepository {
  Future<AppResult<MedicalUser>> getCurrentUserProfile();

  Future<AppResult<void>> updateCurrentUserProfile(MedicalUser user);

  Future<AppResult<void>> deleteCurrentUserProfile();
}

class FirebaseUserRepository implements UserRepository {
  FirebaseUserRepository({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  @override
  Future<AppResult<MedicalUser>> getCurrentUserProfile() async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return AppResult<MedicalUser>.failure(AppError.authRequired);
    }

    try {
      final snapshot = await _firestore
          .collection(FirestoreCollections.medicalUsers)
          .doc(currentUser.uid)
          .get();

      final data = snapshot.data();
      if (!snapshot.exists || data == null) {
        return AppResult<MedicalUser>.failure(AppError.profileNotFound);
      }

      return AppResult<MedicalUser>.success(MedicalUser.fromMap(data));
    } on FirebaseException catch (error) {
      AppLogger.warn('Profile read failed: ${error.code}');
      return AppResult<MedicalUser>.failure(AppError.unknown);
    } catch (error) {
      AppLogger.error('Unexpected profile read failure: $error');
      return AppResult<MedicalUser>.failure(AppError.unknown);
    }
  }

  @override
  Future<AppResult<void>> updateCurrentUserProfile(MedicalUser user) async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return AppResult<void>.failure(AppError.authRequired);
    }

    try {
      await _firestore
          .collection(FirestoreCollections.medicalUsers)
          .doc(currentUser.uid)
          .update(user.copyWith(uid: currentUser.uid).toMap());

      return AppResult<void>.success();
    } on FirebaseException catch (error) {
      AppLogger.warn('Profile update failed: ${error.code}');
      return AppResult<void>.failure(AppError.unknown);
    } catch (error) {
      AppLogger.error('Unexpected profile update failure: $error');
      return AppResult<void>.failure(AppError.unknown);
    }
  }

  @override
  Future<AppResult<void>> deleteCurrentUserProfile() async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return AppResult<void>.failure(AppError.authRequired);
    }

    try {
      await _firestore
          .collection(FirestoreCollections.medicalUsers)
          .doc(currentUser.uid)
          .delete();

      return AppResult<void>.success();
    } on FirebaseException catch (error) {
      AppLogger.warn('Profile delete failed: ${error.code}');
      return AppResult<void>.failure(AppError.unknown);
    } catch (error) {
      AppLogger.error('Unexpected profile delete failure: $error');
      return AppResult<void>.failure(AppError.unknown);
    }
  }
}
