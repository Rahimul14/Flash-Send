import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme.dart';
import '../services/transfer_state.dart';
import '../widgets/done_view.dart';
import '../widgets/exit_dialog.dart';
import '../widgets/running_view.dart';

class TransferScreen extends StatelessWidget {
  const TransferScreen(this.state, {super.key, required this.onCancel});
  final TransferState state;
  final VoidCallback onCancel;

  Future<void> _back(BuildContext context) async {
    if (!await confirmExit(context, busy: true)) return;
    if (state.finished) return;
    onCancel();
    await SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: state,
        builder: (context, _) => PopScope(
          canPop: state.finished,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _back(context);
          },
          child: Scaffold(
            backgroundColor: navy,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                  child: state.finished
                      ? DoneView(state)
                      : RunningView(state, onCancel),
                ),
              ),
            ),
          ),
        ),
      );
}
