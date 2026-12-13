import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/auth/presentation/auth_providers.dart';
import 'package:school_erp/features/auth/presentation/auth_scaffold.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _board = TextEditingController();
  final _address = TextEditingController();
  late final TextEditingController _year;
  String _type = 'school';
  var _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final start = now.month >= 4 ? now.year : now.year - 1;
    final end = ((start + 1) % 100).toString().padLeft(2, '0');
    _year = TextEditingController(text: '$start-$end');
  }

  @override
  void dispose() {
    _name.dispose();
    _board.dispose();
    _address.dispose();
    _year.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final error =
        await ref.read(authNotifierProvider.notifier).completeOnboarding(
              schoolName: _name.text.trim(),
              schoolType: _type,
              board: _board.text.trim().isEmpty ? null : _board.text.trim(),
              address:
                  _address.text.trim().isEmpty ? null : _address.text.trim(),
              yearName: _year.text.trim(),
            );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Set up your school',
      subtitle:
          'This creates your institution. You can add classes and students from the dashboard.',
      footer: TextButton(
        onPressed: _busy
            ? null
            : () => ref.read(authNotifierProvider.notifier).logout(),
        child: const Text('Sign out'),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _name,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'School or college name',
                prefixIcon: Icon(Icons.account_balance),
              ),
              validator: (value) => value == null || value.trim().length < 2
                  ? 'Enter the institution name'
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<String>(
              value: _type,
              decoration: const InputDecoration(
                labelText: 'Type',
                prefixIcon: Icon(Icons.category),
              ),
              items: const [
                DropdownMenuItem(value: 'school', child: Text('School')),
                DropdownMenuItem(
                  value: 'junior',
                  child: Text('Junior college'),
                ),
                DropdownMenuItem(
                  value: 'senior',
                  child: Text('Senior college'),
                ),
              ],
              onChanged: _busy
                  ? null
                  : (value) {
                      if (value != null) setState(() => _type = value);
                    },
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _board,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Board or university',
                hintText: 'Optional',
                prefixIcon: Icon(Icons.menu_book),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _year,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Academic year',
                prefixIcon: Icon(Icons.calendar_today),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter a year'
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _address,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Address',
                hintText: 'Optional',
                prefixIcon: Icon(Icons.place),
              ),
              onFieldSubmitted: (_) => _submit(),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.md),
              AuthErrorBanner(message: _error!),
            ],
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _busy ? null : _submit,
                child: _busy
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Go to dashboard'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
