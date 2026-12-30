import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/data/models/user_model.dart';
import 'package:daftare/features/settings/settings_enums.dart';

/// Shop profile for this session, loaded from the account API.
class SettingsState extends Equatable {
  const SettingsState({
    this.profile,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isSaving = false,
    this.isChangingPassword = false,
    this.isLoggingOut = false,
    this.isDeleting = false,
    this.success,
    this.successMessage,
    this.errorMessage,
  });

  final UserModel? profile;
  final bool hasLoaded;
  final bool isLoading;
  final bool isSaving;
  final bool isChangingPassword;
  final bool isLoggingOut;
  final bool isDeleting;
  final SettingsSuccess? success;
  final String? successMessage;
  final String? errorMessage;

  bool get isBusy =>
      isSaving || isChangingPassword || isLoggingOut || isDeleting;

  SettingsState copyWith({
    UserModel? profile,
    bool? hasLoaded,
    bool? isLoading,
    bool? isSaving,
    bool? isChangingPassword,
    bool? isLoggingOut,
    bool? isDeleting,
    SettingsSuccess? success,
    bool clearSuccess = false,
    String? successMessage,
    bool clearSuccessMessage = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SettingsState(
      profile: profile ?? this.profile,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isChangingPassword: isChangingPassword ?? this.isChangingPassword,
      isLoggingOut: isLoggingOut ?? this.isLoggingOut,
      isDeleting: isDeleting ?? this.isDeleting,
      success: clearSuccess ? null : (success ?? this.success),
      successMessage: clearSuccessMessage
          ? null
          : (successMessage ?? this.successMessage),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        profile,
        hasLoaded,
        isLoading,
        isSaving,
        isChangingPassword,
        isLoggingOut,
        isDeleting,
        success,
        successMessage,
        errorMessage,
      ];
}
