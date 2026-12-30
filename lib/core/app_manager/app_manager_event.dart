import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/data/models/auth_session_model.dart';

sealed class AppManagerEvent extends Equatable {
  const AppManagerEvent();

  @override
  List<Object?> get props => [];
}

/// Reads the stored token and decides whether a session is still open.
final class SessionRestoreRequested extends AppManagerEvent {
  const SessionRestoreRequested();
}

/// Stores the token from a successful login or register and sets the header.
final class AddAuthHeaderRequested extends AppManagerEvent {
  const AddAuthHeaderRequested(this.session);

  final AuthSessionModel session;

  @override
  List<Object?> get props => [session];
}

/// Clears the header and the stored token.
final class SessionCleared extends AppManagerEvent {
  const SessionCleared();
}
