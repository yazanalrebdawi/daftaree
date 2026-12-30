import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/data/models/auth_session_model.dart';
import 'package:daftare/features/auth/data/models/user_model.dart';

sealed class AppManagerState extends Equatable {
  const AppManagerState();

  UserModel? get user => null;

  bool get isLoggedIn => false;

  @override
  List<Object?> get props => [];
}

/// Session not resolved yet. Startup stays here until restore finishes.
final class AppManagerInitial extends AppManagerState {
  const AppManagerInitial();
}

final class AppManagerUnauthenticated extends AppManagerState {
  const AppManagerUnauthenticated();
}

/// Session restored from storage.
final class AppManagerLoggedIn extends AppManagerState {
  const AppManagerLoggedIn({this.user});

  @override
  final UserModel? user;

  @override
  bool get isLoggedIn => true;

  @override
  List<Object?> get props => [user];
}

/// Fresh login or register.
final class AppManagerAuthenticated extends AppManagerState {
  const AppManagerAuthenticated(this.session);

  final AuthSessionModel session;

  @override
  UserModel? get user => session.user;

  @override
  bool get isLoggedIn => true;

  @override
  List<Object?> get props => [session];
}
