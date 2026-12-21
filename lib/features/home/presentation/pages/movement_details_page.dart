import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_details_body.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/manual_movement_sheet.dart';

void openMovementDetails(BuildContext context, TransactionModel movement) {
  final bloc = context.read<MovementsBloc>();
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: MovementDetailsPage(movementId: movement.id),
      ),
    ),
  );
}

class MovementDetailsPage extends StatelessWidget {
  const MovementDetailsPage({required this.movementId, super.key});

  final int movementId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MovementsBloc, MovementsState>(
          builder: (context, state) {
            final movement = _movement(state.movements);
            if (movement == null) return const SizedBox.shrink();
            return MovementDetailsBody(
              movement: movement,
              voicePath: state.voicePathFor(movement.id),
              onBack: () => Navigator.of(context).pop(),
              onEdit: () => showManualMovementSheet(
                context,
                draft: ManualMovementDraft.fromMovement(
                  movement,
                  voicePath: state.voicePathFor(movement.id),
                ),
                onSaved: (updated, voicePath) => context
                    .read<MovementsBloc>()
                    .add(MovementSaveRequested(updated, voicePath: voicePath)),
              ),
              onDelete: () {
                context
                    .read<MovementsBloc>()
                    .add(MovementDeleteRequested(movement.id));
                Navigator.of(context).pop();
              },
            );
          },
        ),
      ),
    );
  }

  TransactionModel? _movement(List<TransactionModel> movements) {
    for (final movement in movements) {
      if (movement.id == movementId) return movement;
    }
    return null;
  }
}

class MovementDetailsHeader extends StatelessWidget {
  const MovementDetailsHeader({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
          child: Icon(
            Icons.arrow_back,
            color: AppColors.ink,
            size: UI.sizes.iconMd,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          AppStrings.movementDetailsTitle,
          style: UI.typography.headlineSmall,
        ),
      ],
    );
  }
}

