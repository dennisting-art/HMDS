import 'package:flutter/material.dart';
import 'package:hmd_system/features/appointments/data/appointment_repository.dart';
import 'package:hmd_system/features/appointments/domain/appointment.dart';
import 'package:hmd_system/features/profile/data/user_repository.dart';
import 'package:hmd_system/features/profile/domain/medical_user.dart';
import 'package:hmd_system/pages/settings.dart';
import 'package:hmd_system/pages/profile/Userprofile.dart';

class listApt extends StatefulWidget {
  @override
  _listAptState createState() => _listAptState();
}

class _listAptState extends State<listApt> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final UserRepository _userRepository = FirebaseUserRepository();
  final AppointmentRepository _appointmentRepository =
      FirebaseAppointmentRepository();

  MedicalUser loggedInUser = MedicalUser.empty();
  List<Appointment> apts = <Appointment>[];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadUser();
    loadApt();
  }

  Future<void> loadUser() async {
    final result = await _userRepository.getCurrentUserProfile();
    if (!mounted) {
      return;
    }
    if (result.isSuccess) {
      setState(() {
        loggedInUser = result.requireData;
      });
      return;
    }
    setState(() {
      errorMessage = result.error!.message;
    });
  }

  Future<void> loadApt() async {
    final result = await _appointmentRepository.listAppointmentsForCurrentUser();
    if (!mounted) {
      return;
    }
    if (result.isSuccess) {
      setState(() {
        apts = result.requireData;
      });
      return;
    }
    setState(() {
      errorMessage = result.error!.message;
    });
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
          'Appointment List',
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
                      builder: (context) => userProfile(),
                    ),
                  );
                },
                icon: Icon(
                  Icons.person,
                  color: Colors.black,
                ),
                label: Text(''),
              ),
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  errorMessage!,
                  style: TextStyle(color: Colors.red[700]),
                ),
              ),
            Expanded(
              child: apts.isEmpty
                  ? Center(child: Text('No appointments found.'))
                  : ListView.builder(
                      itemCount: apts.length,
                      itemBuilder: (context, index) {
                        final appointment = apts[index];
                        return Card(
                          child: ExpansionTile(
                            title: Text(
                              appointment.title.isEmpty
                                  ? 'Untitled appointment'
                                  : appointment.title,
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                            children: [
                              ListTile(
                                title: Text(appointment.details.isEmpty
                                    ? 'No details'
                                    : appointment.details),
                                subtitle: Text(
                                  [
                                    appointment.day,
                                    appointment.month,
                                    appointment.year,
                                    appointment.hour,
                                    appointment.minute,
                                  ].where((value) => value.isNotEmpty).join(' '),
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
            Card(
                child: Container(
              child: Column(
                children: <Widget>[
                  ListTile(
                    title: Text(
                      "Name",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "${loggedInUser.name}",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
      endDrawer: ClipPath(
        clipper: _DrawerClipper(),
        child: Drawer(
          child: Container(
            padding: const EdgeInsets.only(top: 48.0),
            child: Column(
              children: <Widget>[
                Text(
                  "Notifications",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
          ),
        ),
      ),
      key: _scaffoldKey,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal[200],
        onPressed: () {
          _scaffoldKey.currentState?.openEndDrawer();
        },
        child: Icon(
          Icons.notifications,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _DrawerClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(50, 0);
    path.quadraticBezierTo(0, size.height / 2, 50, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
