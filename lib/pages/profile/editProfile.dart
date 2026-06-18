import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hmd_system/core/errors/app_result.dart';
import 'package:hmd_system/core/validation/app_validators.dart';
import 'package:hmd_system/features/profile/data/user_repository.dart';
import 'package:hmd_system/features/profile/domain/medical_user.dart';
import 'package:hmd_system/pages/settings.dart';

class editProfile extends StatefulWidget {
  const editProfile({Key? key}) : super(key: key);

  @override
  _editProfileState createState() => _editProfileState();
}

class _editProfileState extends State<editProfile> {
  final formkey = GlobalKey<FormState>();
  final UserRepository _userRepository = FirebaseUserRepository();

  late Future<AppResult<MedicalUser>> _profileFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = _userRepository.getCurrentUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      appBar: AppBar(
        backgroundColor: Colors.lightBlue[800],
        elevation: 0,
        leading: BackButton(),
        title: Text(
          'Edit Profile',
          style: TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: <Widget>[
          Row(
            children: [
              TextButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => setPage(),
                    ),
                  );
                },
                icon: Icon(
                  Icons.settings,
                  color: Colors.black,
                ),
                label: Text(''),
              ),
            ],
          )
        ],
      ),
      body: FutureBuilder<AppResult<MedicalUser>>(
        future: _profileFuture,
        builder: (_, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          final result = snapshot.data;
          if (result == null || !result.isSuccess) {
            return Center(
              child: Text(
                result?.error?.message ?? 'Unable to load profile.',
                style: TextStyle(color: Colors.red[700]),
              ),
            );
          }

          return _EditProfileForm(
            profile: result.requireData,
            formKey: formkey,
            onUpdate: _updateProfile,
            onReset: _resetProfile,
          );
        },
      ),
    );
  }

  Future<void> _updateProfile(MedicalUser profile) async {
    final result = await _userRepository.updateCurrentUserProfile(profile);
    if (!mounted) {
      return;
    }
    if (result.isSuccess) {
      Fluttertoast.showToast(msg: "Profile Update Successfully");
      Navigator.pop(context);
      return;
    }
    Fluttertoast.showToast(msg: result.error!.message);
  }

  Future<void> _resetProfile() async {
    final result = await _userRepository.deleteCurrentUserProfile();
    if (!mounted) {
      return;
    }
    if (result.isSuccess) {
      Fluttertoast.showToast(msg: "Profile Cleared");
      Navigator.pop(context);
      return;
    }
    Fluttertoast.showToast(msg: result.error!.message);
  }
}

class _EditProfileForm extends StatelessWidget {
  const _EditProfileForm({
    Key? key,
    required this.profile,
    required this.formKey,
    required this.onUpdate,
    required this.onReset,
  }) : super(key: key);

  final MedicalUser profile;
  final GlobalKey<FormState> formKey;
  final ValueChanged<MedicalUser> onUpdate;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    var name = profile.name;
    var post = profile.post;
    var dept = profile.dept;
    var hosp = profile.hosp;
    var street = profile.street;
    var city = profile.city;
    var postcode = profile.postcode;
    var state = profile.state;
    var country = profile.country;

    return Form(
      key: formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        child: ListView(
          children: [
            _ProfileTextField(
              initialValue: name,
              labelText: 'Name: ',
              validator: AppValidators.name,
              onChanged: (value) => name = value,
            ),
            _ProfileTextField(
              initialValue: post,
              labelText: 'Position: ',
              validator: (value) =>
                  AppValidators.requiredText(value, 'Position'),
              onChanged: (value) => post = value,
            ),
            _ProfileTextField(
              initialValue: dept,
              labelText: 'Department: ',
              validator: (value) =>
                  AppValidators.requiredText(value, 'Department'),
              onChanged: (value) => dept = value,
            ),
            _ProfileTextField(
              initialValue: hosp,
              labelText: 'Hospital: ',
              validator: (value) =>
                  AppValidators.requiredText(value, 'Hospital'),
              onChanged: (value) => hosp = value,
            ),
            _ProfileTextField(
              initialValue: street,
              labelText: 'Street: ',
              validator: (value) => AppValidators.requiredText(value, 'Street'),
              onChanged: (value) => street = value,
            ),
            _ProfileTextField(
              initialValue: city,
              labelText: 'City: ',
              validator: (value) => AppValidators.requiredText(value, 'City'),
              onChanged: (value) => city = value,
            ),
            _ProfileTextField(
              initialValue: postcode,
              labelText: 'Postcode: ',
              validator: (value) =>
                  AppValidators.requiredText(value, 'Postcode'),
              onChanged: (value) => postcode = value,
            ),
            _ProfileTextField(
              initialValue: state,
              labelText: 'State: ',
              validator: (value) => AppValidators.requiredText(value, 'State'),
              onChanged: (value) => state = value,
            ),
            _ProfileTextField(
              initialValue: country,
              labelText: 'Country: ',
              validator: (value) =>
                  AppValidators.requiredText(value, 'Country'),
              onChanged: (value) => country = value,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      onUpdate(
                        profile.copyWith(
                          name: name,
                          post: post,
                          dept: dept,
                          hosp: hosp,
                          street: street,
                          city: city,
                          postcode: postcode,
                          state: state,
                          country: country,
                        ),
                      );
                    }
                  },
                  child: Text(
                    'Update',
                    style: TextStyle(fontSize: 18.0),
                  ),
                ),
                ElevatedButton(
                  onPressed: onReset,
                  child: Text(
                    'Reset',
                    style: TextStyle(fontSize: 18.0),
                  ),
                  style: ElevatedButton.styleFrom(primary: Colors.blueGrey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTextField extends StatelessWidget {
  const _ProfileTextField({
    Key? key,
    required this.initialValue,
    required this.labelText,
    required this.validator,
    required this.onChanged,
  }) : super(key: key);

  final String initialValue;
  final String labelText;
  final FormFieldValidator<String> validator;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.0),
      child: TextFormField(
        initialValue: initialValue,
        autofocus: false,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(fontSize: 20.0),
          border: OutlineInputBorder(),
          errorStyle: TextStyle(color: Colors.red, fontSize: 15),
        ),
        validator: validator,
      ),
    );
  }
}
