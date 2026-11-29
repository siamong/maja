import '/backend/schema/structs/index.dart';
import 'custom_auth_manager.dart';

export 'custom_auth_manager.dart';

final _authManager = CustomAuthManager();
CustomAuthManager get authManager => _authManager;

String get currentUserUid {
  final uid = currentUser?.uid;
  // Older builds could persist the literal string "null" as the uid.
  return (uid == null || uid == 'null') ? '' : uid;
}
String? get currentAuthenticationToken => authManager.authenticationToken;
String? get currentAuthRefreshToken => authManager.refreshToken;
DateTime? get currentAuthTokenExpiration => authManager.tokenExpiration;
CurrentUserStruct? get currentUserData => currentUser?.userData;
