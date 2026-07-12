import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/store_card.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';

class StoresPage extends StatelessWidget {
  const StoresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.stores,
        actions: [
          IconButton(
            icon: const Icon(Icons.map_rounded),
            onPressed: () => context.push('/nearby-stores'),
          ),
        ],
      ),
      body: BlocBuilder<CatalogCubit, CatalogState>(
        builder: (context, state) {
          if (state is CatalogLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: state.stores.length,
              itemBuilder: (context, index) {
                final store = state.stores[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: StoreCard(
                    store: store,
                    onTap: () => context.push('/store/${store.id}'),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
