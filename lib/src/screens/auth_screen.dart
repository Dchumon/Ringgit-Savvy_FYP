import '../localization.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../app.dart';
import '../color_theme.dart';
import '../models.dart' show AppColorTheme;

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailKey = GlobalKey<FormFieldState<String>>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _registering = false;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      if (_registering) {
        final signedIn = await widget.controller.register(
          _email.text.trim(), _password.text,
        );
        if (mounted && !signedIn) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: AppText('Check your email to confirm your account, then log in.'),
          ));
        }
      } else {
        await widget.controller.signIn(_email.text.trim(), _password.text);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: AppText(appStrings(context).signInFailed(translate(context, (error).toString())))),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _google() async {
    setState(() => _busy = true);
    try {
      await widget.controller.signInWithGoogle();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: AppText(appStrings(context).googleSignInFailed(translate(context, (error).toString())))),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _forgotPassword() async {
    if (!_emailKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await widget.controller.requestPasswordReset(_email.text.trim());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: AppText('If an account exists for this email, you will receive a password reset link. Check your inbox and spam folder.'),
        ));
      }
    } on AuthException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: AppText(error.message)),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: AppText('Could not send the reset email. Check your connection and try again.'),
        ));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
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
                        Wrap(
                          alignment: WrapAlignment.end,
                          children: [
                            PopupMenuButton<AppColorTheme>(
                              tooltip: appStrings(context).gameAppearance,
                              icon: const Icon(Icons.palette_outlined),
                              enabled: !_busy,
                              onSelected: widget.controller.selectSignInTheme,
                              itemBuilder: (context) => [
                                for (final palette in AppColorTheme.values)
                                  CheckedPopupMenuItem(
                                    value: palette,
                                    checked: widget.controller.colorTheme == palette,
                                    child: Row(children: [
                                      CircleAvatar(radius: 8, backgroundColor: palette.swatch),
                                      const SizedBox(width: 10),
                                      Flexible(child: AppText(palette.label)),
                                    ]),
                                  ),
                              ],
                            ),
                            LanguageButton(onSelected: widget.controller.setLanguage),
                          ],
                        ),
                        Center(
                          child: Image.asset(
                            'assets/images/ringgit_savvy_logo.png',
                            height: 52,
                            fit: BoxFit.contain,
                            excludeFromSemantics: true,
                          ),
                        ),
                        const SizedBox(height: 12),
                        AppText('Welcome to RinggitSavvy',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 8),
                        const AppText('Choose how you want to play.',
                            textAlign: TextAlign.center),
                        const SizedBox(height: 24),
                        FilledButton.tonalIcon(
                          onPressed: _busy ? null : widget.controller.playAsGuest,
                          icon: const Icon(Icons.person_outline_rounded),
                          label: const AppText('Play as guest'),
                        ),
                        const SizedBox(height: 8),
                        const AppText('Guest progress lasts only for this session.',
                            textAlign: TextAlign.center),
                        if (widget.controller.repository.supabaseEnabled) ...[
                          const Divider(height: 36),
                          AppText(_registering ? 'Create an account' : 'Log in',
                              style: Theme.of(context).textTheme.titleLarge),
                          const SizedBox(height: 12),
                          Form(
                            key: _formKey,
                            child: Column(children: [
                              TextFormField(
                                key: _emailKey,
                                controller: _email,
                                enabled: !_busy,
                                keyboardType: TextInputType.emailAddress,
                                autofillHints: const [AutofillHints.email],
                                decoration: InputDecoration(labelText: translate(context, 'Email')),
                                validator: (value) => value != null &&
                                        RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())
                                    ? null : translate(context, 'Enter a valid email'),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _password,
                                enabled: !_busy,
                                obscureText: true,
                                autofillHints: [
                                  _registering ? AutofillHints.newPassword : AutofillHints.password,
                                ],
                                decoration: InputDecoration(labelText: translate(context, 'Password')),
                                validator: (value) => value != null && value.length >= 6
                                    ? null : translate(context, 'Use at least 6 characters'),
                              ),
                            ]),
                          ),
                          if (!_registering)
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: _busy ? null : _forgotPassword,
                                child: const AppText('Forgot password?'),
                              ),
                            ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: _busy ? null : _submit,
                            child: AppText(_registering ? 'Register' : 'Log in'),
                          ),
                          TextButton(
                            onPressed: _busy ? null : () => setState(() {
                              _registering = !_registering;
                              _formKey.currentState?.reset();
                            }),
                            child: AppText(_registering
                                ? 'Already have an account? Log in'
                                : 'New here? Register'),
                          ),
                          const Divider(height: 24),
                          OutlinedButton.icon(
                            onPressed: _busy ? null : _google,
                            icon: const Icon(Icons.login_rounded),
                            label: const AppText('Continue with Google'),
                          ),
                        ] else ...[
                          const SizedBox(height: 16),
                          const AppText('Account sign in needs Supabase configuration.',
                              textAlign: TextAlign.center),
                        ],
                        if (_busy) const Padding(
                          padding: EdgeInsets.only(top: 16),
                          child: LinearProgressIndicator(),
                        ),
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
