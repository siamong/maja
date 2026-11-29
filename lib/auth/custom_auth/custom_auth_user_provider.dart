import 'package:rxdart/rxdart.dart';

import '/backend/schema/structs/index.dart';
import 'custom_auth_manager.dart';

class MajaAuthUser {
  MajaAuthUser({
    required this.loggedIn,
    this.uid,
    this.userData,
  });

  bool loggedIn;
  String? uid;
  CurrentUserStruct? userData;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<MajaAuthUser> majaAuthUserSubject =
    BehaviorSubject.seeded(MajaAuthUser(loggedIn: false));
Stream<MajaAuthUser> majaAuthUserStream() =>
    majaAuthUserSubject.asBroadcastStream().map((user) => currentUser = user);
