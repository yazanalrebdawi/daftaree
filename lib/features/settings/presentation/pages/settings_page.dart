import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:daftare/core/app_manager/app_manager_bloc.dart';
import 'package:daftare/core/app_manager/app_manager_event.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/auth/helpers/base_currency.dart';
import 'package:daftare/features/auth/data/models/user_model.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/settings/helpers/shop_phone.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_event.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';
import 'package:daftare/features/settings/presentation/widgets/change_password_dialog.dart';
import 'package:daftare/features/settings/presentation/widgets/delete_account_sheet.dart';
import 'package:daftare/features/settings/presentation/widgets/logout_confirm_sheet.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_account_section.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_currency_section.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_header.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_load_error.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_profile_card.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_shop_section.dart';
import 'package:daftare/features/settings/settings_enums.dart';

void openSettings(BuildContext context) {
  final settingsBloc = context.read<SettingsBloc>();
  final exchangeRateBloc = context.read<ExchangeRateBloc>();
  if (!settingsBloc.state.hasLoaded && !settingsBloc.state.isLoading) {
    settingsBloc.add(const SettingsRequested());
  }
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: settingsBloc),
          BlocProvider.value(value: exchangeRateBloc),
        ],
        child: const SettingsPage(),
      ),
    ),
  );
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final TextEditingController _shopNameController;
  late final TextEditingController _ownerNameController;
  late final FocusNode _shopNameFocus;
  late final FocusNode _ownerNameFocus;
  late BaseCurrency _currency;
  late bool _dualCurrencyEnabled;
  final _formKey = GlobalKey<FormState>();
  var _formFilled = false;
  String? _shownError;

  UserModel? get _saved => context.read<SettingsBloc>().state.profile;

  bool get _isDirty {
    final saved = _saved;
    if (saved == null) return false;
    return _shopNameController.text.trim() != saved.shopName ||
        _ownerNameController.text.trim() != (saved.name ?? '') ||
        _currency != baseCurrencyFromCode(saved.defaultCurrency) ||
        _dualCurrencyEnabled != saved.dualCurrencyEnabled;
  }

  bool get _canSave =>
      _formFilled && _isDirty && _shopNameController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    final profile = context.read<SettingsBloc>().state.profile;
    _shopNameController = TextEditingController(text: profile?.shopName ?? '');
    _ownerNameController = TextEditingController(text: profile?.name ?? '');
    _shopNameFocus = FocusNode();
    _ownerNameFocus = FocusNode();
    _currency = baseCurrencyFromCode(profile?.defaultCurrency ?? 'SYP');
    _dualCurrencyEnabled = profile?.dualCurrencyEnabled ?? true;
    _formFilled = profile != null;
    if (profile == null) {
      context.read<SettingsBloc>().add(const SettingsRequested());
    }
  }

  void _applyProfile(UserModel profile) {
    _shopNameController.text = profile.shopName;
    _ownerNameController.text = profile.name ?? '';
    _currency = baseCurrencyFromCode(profile.defaultCurrency);
    _dualCurrencyEnabled = profile.dualCurrencyEnabled;
    _formFilled = true;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<SettingsBloc>().add(
          SettingsSaveRequested(
            shopName: _shopNameController.text,
            ownerName: _ownerNameController.text,
            currency: _currency,
            dualCurrencyEnabled: _dualCurrencyEnabled,
          ),
        );
  }

  Future<void> _changePassword() async {
    final message = await showChangePasswordDialog(context);
    if (message == null || message.isEmpty || !mounted) return;
    ToastificationUtil.success(message);
  }

  void _confirmLogout() {
    AppBottomSheet.show(
      context,
      title: AppStrings.logoutConfirmTitle,
      subtitle: AppStrings.logoutConfirmBody,
      child: LogoutConfirmSheet(
        onConfirm: () =>
            context.read<SettingsBloc>().add(const SettingsLogoutRequested()),
      ),
    );
  }

  void _confirmDelete() {
    final settingsBloc = context.read<SettingsBloc>();
    AppBottomSheet.show(
      context,
      title: AppStrings.deleteAccountTitle,
      subtitle: AppStrings.deleteAccountConfirmBody,
      child: BlocProvider.value(
        value: settingsBloc,
        child: const DeleteAccountSheet(),
      ),
    );
  }

  void _endSession() {
    di<AppManagerBloc>().add(const SessionCleared());
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<SettingsBloc, SettingsState>(
          listenWhen: (previous, current) {
            final loaded = !previous.hasLoaded && current.hasLoaded;
            final saved = current.success == SettingsSuccess.saved &&
                previous.success != current.success;
            final ended = (current.success == SettingsSuccess.loggedOut ||
                    current.success == SettingsSuccess.accountDeleted) &&
                previous.success != current.success;
            final failed = current.errorMessage != null &&
                current.errorMessage != previous.errorMessage &&
                current.hasLoaded &&
                !previous.isChangingPassword &&
                !previous.isDeleting;
            return loaded || saved || ended || failed;
          },
          listener: (context, state) {
            if (state.success == SettingsSuccess.loggedOut ||
                state.success == SettingsSuccess.accountDeleted) {
              _endSession();
              return;
            }

            final profile = state.profile;
            if (profile != null &&
                (state.success == SettingsSuccess.saved || !_formFilled)) {
              setState(() => _applyProfile(profile));
            }

            if (state.success == SettingsSuccess.saved) {
              ToastificationUtil.success(AppStrings.settingsSaved);
            }

            final message = state.errorMessage;
            if (message != null &&
                message.isNotEmpty &&
                message != _shownError) {
              _shownError = message;
              ToastificationUtil.error(message);
            }
            if (message == null) _shownError = null;
          },
          builder: (context, state) {
            final profile = state.profile;
            if (state.isLoading && !state.hasLoaded) {
              return ListView(
                padding: const EdgeInsets.all(AppSizes.pageGutter),
                children: [
                  SettingsHeader(onBack: () => Navigator.of(context).pop()),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ],
              );
            }

            if (!state.hasLoaded || profile == null) {
              return ListView(
                padding: const EdgeInsets.all(AppSizes.pageGutter),
                children: [
                  SettingsHeader(onBack: () => Navigator.of(context).pop()),
                  SettingsLoadError(
                    message: state.errorMessage ??
                        AppStrings.toastSomethingWentWrong,
                    onRetry: () => context
                        .read<SettingsBloc>()
                        .add(const SettingsRetryRequested()),
                  ),
                ],
              );
            }

            return Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: ListView(
                padding: const EdgeInsets.all(AppSizes.pageGutter),
                children: [
                  SettingsHeader(onBack: () => Navigator.of(context).pop()),
                  const SizedBox(height: 16),
                  SettingsProfileCard(
                    shopName: profile.shopName,
                    phone: formatShopPhone(profile.phone),
                  ),
                  const SizedBox(height: 24),
                  SettingsShopSection(
                    shopNameController: _shopNameController,
                    ownerNameController: _ownerNameController,
                    phone: formatShopPhone(profile.phone),
                    shopNameFocus: _shopNameFocus,
                    ownerNameFocus: _ownerNameFocus,
                    onChanged: () => setState(() {}),
                  ),
                  const SizedBox(height: 24),
                  SettingsCurrencySection(
                    currency: _currency,
                    dualCurrencyEnabled: _dualCurrencyEnabled,
                    onCurrencyChanged: (currency) =>
                        setState(() => _currency = currency),
                    onDualCurrencyChanged: (enabled) =>
                        setState(() => _dualCurrencyEnabled = enabled),
                    onChangePassword: _changePassword,
                  ),
                  const SizedBox(height: 16),
                  LoadingButtonBlocBuilder<SettingsBloc, SettingsState>(
                    isLoadingFromState: (state) => state.isSaving,
                    label: AppStrings.saveChanges,
                    onPressed: _canSave ? _save : null,
                  ),
                  const SizedBox(height: 24),
                  SettingsAccountSection(
                    onLogout: _confirmLogout,
                    onDeleteAccount: _confirmDelete,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _shopNameController.dispose();
    _ownerNameController.dispose();
    _shopNameFocus.dispose();
    _ownerNameFocus.dispose();
    super.dispose();
  }
}
