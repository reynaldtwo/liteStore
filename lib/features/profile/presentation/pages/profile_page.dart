import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/feedback/ui_feedback.dart';
import 'package:nubiqta/core/ui/atoms/app_section_card.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';
import 'package:nubiqta/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:nubiqta/features/profile/presentation/validators/profile_validator.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the ProfilePage type.
class ProfilePage extends StatefulWidget {
  /// Creates a ProfilePage.
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _personNameController = TextEditingController();
  final _businessNameController = TextEditingController();

  bool _initialized = false;
  int _lastSuccessTick = 0;

  @override
  void dispose() {
    _personNameController.dispose();
    _businessNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = ProfileCubit(
          profileRepository: context.read<IProfileRepository>(),
        );
        unawaited(cubit.load());
        return cubit;
      },
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.ready && !_initialized) {
            _personNameController.text = state.profile.personName;
            _businessNameController.text = state.profile.businessName ?? '';
            _initialized = true;
          }

          if (state.successTick > _lastSuccessTick) {
            _lastSuccessTick = state.successTick;
            showAppSnackBar(
              context,
              message: context.l10n.feedbackProfileSaved,
              style: AppFeedbackStyle.success,
            );
            unawaited(context.read<IHapticService>().success());
          }

          if (state.errorCode != null) {
            showAppSnackBar(
              context,
              message: _errorMessage(context, state.errorCode!),
              style: AppFeedbackStyle.error,
            );
            unawaited(context.read<IHapticService>().error());
            context.read<ProfileCubit>().clearError();
          }
        },
        builder: (context, state) {
          final l10n = context.l10n;

          return Scaffold(
            appBar: AppBar(title: Text(l10n.profileTitle)),
            body: state.status == ProfileStatus.loading && !_initialized
                ? const Center(child: CircularProgressIndicator())
                : SafeArea(
                    child: Form(
                      key: _formKey,
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 100),
                        children: [
                          _ProfileHeaderCard(
                            name: _personNameController.text,
                          ),
                          const SizedBox(height: 10),
                          AppSectionCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.profileSectionIdentity,
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _personNameController,
                                  textInputAction: TextInputAction.next,
                                  decoration: InputDecoration(
                                    labelText: l10n.profilePersonNameLabel,
                                  ),
                                  validator: (value) {
                                    return ProfileValidator.validatePersonName(
                                      context,
                                      value,
                                    );
                                  },
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  controller: _businessNameController,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    labelText: l10n.profileBusinessNameLabel,
                                  ),
                                  validator: (value) {
                                    return ProfileValidator.validateBusinessName(
                                      context,
                                      value,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            bottomNavigationBar: SafeArea(
              minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: FilledButton(
                onPressed: state.status == ProfileStatus.saving
                    ? null
                    : () {
                        if (!_formKey.currentState!.validate()) {
                          showAppSnackBar(
                            context,
                            message: l10n.feedbackFixFormErrors,
                            style: AppFeedbackStyle.warning,
                          );
                          unawaited(
                            context.read<IHapticService>().warning(),
                          );
                          return;
                        }

                        unawaited(
                          context.read<ProfileCubit>().save(
                            personName: _personNameController.text,
                            businessName: _businessNameController.text,
                          ),
                        );
                      },
                child: state.status == ProfileStatus.saving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.profileSave),
              ),
            ),
          );
        },
      ),
    );
  }

  String _errorMessage(BuildContext context, String code) {
    final l10n = context.l10n;

    return switch (code) {
      'profile_name_required' => l10n.profileNameRequired,
      'profile_name_too_long' => l10n.errorProfileNameTooLong,
      'profile_business_name_too_long' => l10n.errorProfileBusinessNameTooLong,
      'profile_load_failed' => l10n.errorProfileLoad,
      'profile_save_failed' => l10n.errorProfileSave,
      _ => l10n.errorGeneric,
    };
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final normalizedName = name.trim();
    final initials = normalizedName.isEmpty
        ? 'N'
        : normalizedName
              .split(RegExp(r'\s+'))
              .where((value) => value.isNotEmpty)
              .take(2)
              .map((value) => value.substring(0, 1).toUpperCase())
              .join();

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF4F46E5),
            Color(0xFF312E81),
          ], // indigo-600 to indigo-900
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4F46E5).withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: const Color(0xFF4F46E5), // indigo-600
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              normalizedName.isEmpty
                  ? context.l10n.profileHeaderNoName
                  : context.l10n.profileHeaderWithName(normalizedName),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
