import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_event.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';
import 'package:daftare/features/home/presentation/pages/exchange_rate_history_page.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_sheet_links.dart';

/// Opens the exchange-rate sheet on the bloc already provided above [context].
void showExchangeRateSheet(BuildContext context) {
  final bloc = context.read<ExchangeRateBloc>();
  bloc.add(const ExchangeRateEditStarted());
  AppBottomSheet.show(
    context,
    title: AppStrings.exchangeRateSheetTitle,
    subtitle: AppStrings.exchangeRateSheetSubtitle,
    child: BlocProvider.value(
      value: bloc,
      child: const ExchangeRateForm(),
    ),
  );
}

/// Body of the exchange rate sheet. The bloc owns the typed value.
class ExchangeRateForm extends StatefulWidget {
  const ExchangeRateForm({super.key});

  @override
  State<ExchangeRateForm> createState() => _ExchangeRateFormState();
}

class _ExchangeRateFormState extends State<ExchangeRateForm> {
  late final TextEditingController _rateController;

  @override
  void initState() {
    super.initState();
    _rateController = TextEditingController(
      text: context.read<ExchangeRateBloc>().state.draft,
    );
    _rateController.addListener(_onDraftChanged);
  }

  void _onDraftChanged() {
    context
        .read<ExchangeRateBloc>()
        .add(ExchangeRateDraftChanged(_rateController.text));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ExchangeRateBloc, ExchangeRateState>(
      listenWhen: (previous, current) {
        final saved = !previous.saved && current.saved;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage &&
            current.errorMessage != AppStrings.exchangeRateInvalid;
        return saved || failed;
      },
      listener: (context, state) {
        if (state.saved) {
          Navigator.of(context).pop();
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state.sypPerUsd != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.primaryTint,
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                ),
                child: Text(
                  formatExchangeRate(state.sypPerUsd ?? 0),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.ltr,
                  style: UI.typography.amount(const TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 16),
            ],
            AppTextField(
              label: AppStrings.exchangeRateFieldLabel,
              controller: _rateController,
              keyboardType: TextInputType.number,
              errorText: state.errorMessage,
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.exchangeRateNote,
              style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(AppSizes.pageGutter),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSizes.radius),
              ),
              child: Text(
                AppStrings.exchangeRateInfo,
                style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
              ),
            ),
            const SizedBox(height: 16),
            ExchangeRateSheetLinks(
              onHistoryTap: () => openExchangeRateHistory(context),
              onCorrectLastTap: () => context
                  .read<ExchangeRateBloc>()
                  .add(const ExchangeRateLastCorrectionRequested()),
            ),
            const SizedBox(height: 16),
            LoadingButtonBlocBuilder<ExchangeRateBloc, ExchangeRateState>(
              isLoadingFromState: (state) => state.isSaving,
              label: AppStrings.saveExchangeRate,
              onPressed: () => context
                  .read<ExchangeRateBloc>()
                  .add(const ExchangeRateSaveRequested()),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _rateController.removeListener(_onDraftChanged);
    _rateController.dispose();
    super.dispose();
  }
}
