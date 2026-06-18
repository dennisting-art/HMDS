import 'package:flutter/material.dart';
import 'package:hmd_system/features/auth/data/auth_repository.dart';
import 'package:hmd_system/pages/authenticate/authenticate.dart';
import 'package:hmd_system/pages/home/home.dart';

class Wrapper extends StatelessWidget {
  Wrapper({Key? key}) : super(key: key);

  final AuthRepository _authRepository = FirebaseAuthRepository();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _authRepository.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData) {
          return homePage();
        }

        return Authenticate();
      },
    );
  }
}
