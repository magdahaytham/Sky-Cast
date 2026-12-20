import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/providers/user_provider.dart';
import 'package:weather_app/widgets/glass_card.dart';
import 'package:weather_app/widgets/weather_background.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Please enter your name';
    if (name.length < 2) return 'Name must be at least 2 characters';
    if (!RegExp(r'^[\p{L} ]+$', unicode: true).hasMatch(name)) {
      return 'Name can only contain letters';
    }
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // The router's redirect moves us to the home screen after this.
      ref.read(userNameProvider.notifier).save(_nameController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return WeatherBackground(
      colors: AppGradients.neutral,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset('assets/images/logo.png', height: 128),
                      const SizedBox(height: 20),
                      Text('Skycast', style: textTheme.headlineSmall),
                      const SizedBox(height: 8),
                      Text(
                        'Beautiful, accurate weather for any city.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium
                            ?.copyWith(color: AppColors.onImageMuted),
                      ),
                      const SizedBox(height: 32),
                      GlassCard(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Form(
                              key: _formKey,
                              child: TextFormField(
                                controller: _nameController,
                                textInputAction: TextInputAction.done,
                                textCapitalization: TextCapitalization.words,
                                validator: _validateName,
                                onFieldSubmitted: (_) => _submit(),
                                decoration: InputDecoration(
                                  labelText: 'Your name',
                                  prefixIcon:
                                      const Icon(Icons.person_outline_rounded),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            FilledButton(
                              onPressed: _submit,
                              child: const Text('Get started'),
                            ),
                          ],
                        ),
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
}
