import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hmd_system/core/config/firestore_paths.dart';
import 'package:hmd_system/core/errors/app_error.dart';
import 'package:hmd_system/core/errors/app_result.dart';
import 'package:hmd_system/core/logging/app_logger.dart';
import 'package:hmd_system/features/profile/domain/medical_user.dart';

abstract class AuthRepository {
  Stream<User?> authStateChanges();

  User? get currentUser;

  Future<AppResult<void>> signIn({
    required String email,
    required String password,
  });

  Future<AppResult<MedicalUser>> registerMedicalUser({
    required String name,
    required String email,
    required String nric,
    required String password,
  });

  Future<AppResult<void>> sendPasswordResetEmail(String email);

  Future<AppResult<void>> signOut();
}

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  @override
  Stream<User?> authStateChanges() => _firebaseAuth.authStateChanges();

  @override
  User? get currentUser => _firebaseAuth.currentUser;

  @override
  Future<AppResult<void>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return AppResult<void>.success();
    } on FirebaseAuthException catch (error) {
      AppLogger.warn('Sign in failed: ${error.code}');
      return AppResult<void>.failure(_mapAuthError(error));
    } catch (error) {
      AppLogger.error('Unexpected sign in failure: $error');
      return AppResult<void>.failure(AppError.unknown);
    }
  }

  @override
  Future<AppResult<MedicalUser>> registerMedicalUser({
    required String name,
    required String email,
    required String nric,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        return AppResult<MedicalUser>.failure(AppError.authRequired);
      }

      final medicalUser = MedicalUser(
        uid: user.uid,
        email: user.email ?? email.trim(),
        name: name.trim(),
        nric: nric.trim(),
      );

      await _firestore
          .collection(FirestoreCollections.medicalUsers)
          .doc(medicalUser.uid)
          .set(medicalUser.toMap());

      return AppResult<MedicalUser>.success(medicalUser);
    } on FirebaseAuthException catch (error) {
      AppLogger.warn('Registration failed: ${error.code}');
      return AppResult<MedicalUser>.failure(_mapAuthError(error));
    } on FirebaseException catch (error) {
      AppLogger.warn('Profile creation failed: ${error.code}');
      return AppResult<MedicalUser>.failure(AppError.unknown);
    } catch (error) {
      AppLogger.error('Unexpected registration failure: $error');
      return AppResult<MedicalUser>.failure(AppError.unknown);
    }
  }

  @override
  Future<AppResult<void>> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
      return AppResult<void>.success();
    } on FirebaseAuthException catch (error) {
      AppLogger.warn('Password reset failed: ${error.code}');
      return AppResult<void>.failure(_mapAuthError(error));
    } catch (error) {
      AppLogger.error('Unexpected password reset failure: $error');
      return AppResult<void>.failure(AppError.unknown);
    }
  }

  @override
  Future<AppResult<void>> signOut() async {
    try {
      await _firebaseAuth.signOut();
      return AppResult<void>.success();
    } catch (error) {
      AppLogger.error('Unexpected sign out failure: $error');
      return AppResult<void>.failure(AppError.unknown);
    }
  }

  AppError _mapAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return const AppError(
          code: 'invalid_email',
          message: 'Please enter a valid email address.',
        );
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return const AppError(
          code: 'invalid_credentials',
          message: 'Email or password is incorrect.',
        );
      case 'email-already-in-use':
        return const AppError(
          code: 'email_already_in_use',
          message: 'This email is already registered.',
        );
      case 'weak-password':
        return const AppError(
          code: 'weak_password',
          message: 'Please choose a stronger password.',
        );
      default:
        return AppError.unknown;
    }
  }
}
