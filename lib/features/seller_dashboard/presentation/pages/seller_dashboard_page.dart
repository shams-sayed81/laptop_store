import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/seller_cubit.dart';
import '../cubit/seller_state.dart';
import '../widgets/seller_mobile_view.dart';
import '../widgets/seller_web_view.dart';

class SellerDashboardPage extends StatelessWidget {
  const SellerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SellerCubit>(
      create: (context) => getIt<SellerCubit>()..loadSellerData(),
      child: CustomScaffold(
        safeAreaTop: false,
        safeAreaBottom: false,
        body: BlocBuilder<SellerCubit, SellerState>(
          builder: (context, state) {
            if (state is SellerLoading) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            } else if (state is SellerError) {
              return Scaffold(
                body: Center(
                  child: Text(AppLocalizations.of(context)!.errorMsg(state.message)),
                ),
              );
            } else if (state is SellerLoaded) {
              final screenWidth = MediaQuery.of(context).size.width;
              final isDesktop = screenWidth > 800;

              if (isDesktop) {
                return SellerWebView(state: state);
              } else {
                return SellerMobileView(state: state);
              }
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
