import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hmd_system/features/auth/data/auth_repository.dart';
import 'package:hmd_system/pages/authenticate/login.dart';

class setPage extends StatefulWidget {
  const setPage({Key? key}) : super(key: key);

  @override
  _setPageState createState() => _setPageState();
}

class _setPageState extends State<setPage> {
  final AuthRepository _authRepository = FirebaseAuthRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      appBar: AppBar(
        backgroundColor: Colors.lightBlue[800],
        elevation: 0.0,
        title: Text('Settings'),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 50.0),
        child: ElevatedButton(
          onPressed: () {
            logout(context);
          },
          child: Text('Logout'),
        ),
      ),
    );
  }

  Future<void> logout(BuildContext context) async {
    final result = await _authRepository.signOut();
    if (!mounted) {
      return;
    }
    if (!result.isSuccess) {
      Fluttertoast.showToast(msg: result.error!.message);
      return;
    }
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (context) => Loginpage()));
  }
}
