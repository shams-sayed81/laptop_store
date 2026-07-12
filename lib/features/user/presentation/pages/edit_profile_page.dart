import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final state = context.read<UserCubit>().state;
    if (state is UserLoaded) {
      _nameController.text = state.profile.name;
      _phoneController.text = state.profile.phoneNumber;
      _addressController.text = state.profile.address;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _onSave() {
    context.read<UserCubit>().updateProfile(
          name: _nameController.text,
          phoneNumber: _phoneController.text,
          address: _addressController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<UserCubit, UserState>(
      listener: (context, state) {
        if (state is UserUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.profileUpdated), backgroundColor: DesignSystem.success),
          );
          context.pop();
        } else if (state is UserError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: DesignSystem.error),
          );
        }
      },
      child: CustomScaffold(
        safeAreaTop: true,
        appBar: CustomAppBar(titleText: AppLocalizations.of(context)!.editProfile),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Form Card
            GlowContainer(
              blurRadius: 10,
              glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
              padding: const EdgeInsets.all(20.0),
              borderRadius: DesignSystem.borderL,
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.name,
                      prefixIcon: const Icon(Icons.person_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.phoneNumber,
                      prefixIcon: const Icon(Icons.phone_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _addressController,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.shippingAddress,
                      prefixIcon: const Icon(Icons.location_on_outlined),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Save Button
            BlocBuilder<UserCubit, UserState>(
              builder: (context, state) {
                final isLoading = state is UserLoading;
                return SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _onSave,
                    child: isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                          )
                        : Text(AppLocalizations.of(context)!.saveChanges),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
