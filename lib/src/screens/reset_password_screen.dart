import '../localization.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../app.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  bool _busy = false;
  bool _updated = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on AuthException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } catch (_) {
      if (mounted) {
        setState(() => _error =
            'Could not complete this request. Check your connection and try again.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await _run(() async {
      await widget.controller.updatePassword(_password.text);
      if (mounted) {
        _password.clear();
        _confirmation.clear();
        setState(() => _updated = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final recoveryError = controller.passwordRecoveryError;
    final canReset =
        controller.repository.currentUser != null && recoveryError == null;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                        Align(alignment: Alignment.centerRight, child: LanguageButton(onSelected: widget.controller.setLanguage)),
                      Icon(Icons.lock_reset_rounded,
                          size: 52,
                          color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 12),
                      AppText(
                          _updated ? 'Password updated' : 'Reset your password',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 16),
                      if (_updated) ...[
                        const AppText('Your new password is ready to use.',
                            textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: _busy
                              ? null
                              : () => _run(controller.finishPasswordRecovery),
                          child: const AppText('Continue to RinggitSavvy'),
                        ),
                      ] else ...[
                        AppText(
                            controller.repository.currentUser?.email ??
                                'Open a valid reset link from your email to choose a new password.',
                            textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        Form(
                          key: _formKey,
                          child: Column(children: [
                            TextFormField(
                              controller: _password,
                              enabled: !_busy && canReset,
                              obscureText: true,
                              autofillHints: const [AutofillHints.newPassword],
                              decoration: InputDecoration(
                                  labelText: translate(context, 'New password')),
                              validator: (value) =>
                                  value != null && value.length >= 6
                                      ? null
                                      : translate(context, 'Use at least 6 characters'),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _confirmation,
                              enabled: !_busy && canReset,
                              obscureText: true,
                              autofillHints: const [AutofillHints.newPassword],
                              decoration: InputDecoration(
                                  labelText: translate(context, 'Confirm new password')),
                              validator: (value) => value == _password.text
                                  ? null
                                  : translate(context, 'Passwords do not match'),
                              onFieldSubmitted:
                                  _busy || !canReset ? null : (_) => _submit(),
                            ),
                          ]),
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: _busy || !canReset ? null : _submit,
                          child: const AppText('Update password'),
                        ),
                      ],
                      if (recoveryError != null || _error != null) ...[
                        const SizedBox(height: 12),
                        AppText(recoveryError ?? _error!,
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.error)),
                      ],
                      TextButton(
                        onPressed:
                            _busy ? null : () => _run(controller.leaveSession),
                        child: const AppText('Back to log in'),
                      ),
                      if (_busy) const LinearProgressIndicator(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
