import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/auth/presentation/auth_providers.dart';
import 'package:school_erp/features/auth/presentation/auth_scaffold.dart';

class PinScreen extends ConsumerStatefulWidget {
  const PinScreen({super.key});

  @override
  ConsumerState<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends ConsumerState<PinScreen> {
  final _pin = TextEditingController();
  final _confirm = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _pin.dispose();
    _confirm.dispose();
    super.dispose();
  }

  String? _validatePin(String? value) {
    if (value == null || !RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'Enter a 4-digit PIN';
    }
    return null;
  }

  Future<void> _submit() async {
    final pinError = _validatePin(_pin.text);
    final confirmError = _validatePin(_confirm.text);
    if (pinError != null || confirmError != null) {
      setState(() => _error = pinError ?? confirmError);
      return;
    }
    if (_pin.text != _confirm.text) {
      setState(() => _error = 'PINs do not match');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final error =
        await ref.read(authNotifierProvider.notifier).setPin(_pin.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Create a PIN',
      subtitle:
          'Choose a 4-digit PIN for this device. You will use your password to sign in.',
      footer: TextButton(
        onPressed: _busy
            ? null
            : () => ref.read(authNotifierProvider.notifier).logout(),
        child: const Text('Sign out'),
      ),
      child: Column(
        children: [
          _PinField(controller: _pin, label: 'PIN'),
          const SizedBox(height: AppSpacing.md),
          _PinField(controller: _confirm, label: 'Confirm PIN'),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.md),
            AuthErrorBanner(message: _error!),
          ],
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _busy ? null : _submit,
              child: _busy
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save PIN'),
            ),
          ),
        ],
      ),
    );
  }
}

class _PinField extends StatelessWidget {
  const _PinField({required this.controller, required this.label});
  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      obscureText: true,
      maxLength: 4,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: label,
        counterText: '',
        prefixIcon: const Icon(Icons.pin),
      ),
    );
  }
}
