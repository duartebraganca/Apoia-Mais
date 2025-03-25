import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class ApoiaMaisAuthUser {
  ApoiaMaisAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<ApoiaMaisAuthUser> apoiaMaisAuthUserSubject =
    BehaviorSubject.seeded(ApoiaMaisAuthUser(loggedIn: false));
Stream<ApoiaMaisAuthUser> apoiaMaisAuthUserStream() => apoiaMaisAuthUserSubject
    .asBroadcastStream()
    .map((user) => currentUser = user);
