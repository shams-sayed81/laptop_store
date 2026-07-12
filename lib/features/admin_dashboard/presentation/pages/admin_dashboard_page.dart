import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/admin_cubit.dart';
import '../cubit/admin_state.dart';
import '../widgets/admin_mobile_view.dart';
import '../widgets/admin_web_view.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AdminCubit>(
      create: (context) => getIt<AdminCubit>()..loadDashboardData(),
      child: CustomScaffold(
        safeAreaTop: false,
        safeAreaBottom: false,
        body: BlocBuilder<AdminCubit, AdminState>(
          builder: (context, state) {
            if (state is AdminLoading) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            } else if (state is AdminError) {
              return Scaffold(
                body: Center(
                  child: Text(AppLocalizations.of(context)!.errorMsg(state.message)),
                ),
              );
            } else if (state is AdminLoaded) {
              final screenWidth = MediaQuery.of(context).size.width;
              final isDesktop = screenWidth > 800;

              if (isDesktop) {
                return AdminWebView(state: state);
              } else {
                return AdminMobileView(state: state);
              }
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
