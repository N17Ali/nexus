import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_state.dart';
import 'package:nexus/features/production/presentation/controllers/production_page_controller.dart';
import 'package:nexus/features/production/presentation/widgets/production_app_bar.dart';
import 'package:nexus/features/production/presentation/widgets/production_page_body.dart';

class ProductionPage extends StatefulWidget {
  const ProductionPage({super.key});

  @override
  State<ProductionPage> createState() => _ProductionPageState();
}

class _ProductionPageState extends State<ProductionPage> {
  late final ProductionPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ProductionPageController();
    _controller.initialize(context);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        final canManage = context.read<AuthCubit>().hasPermission(
          "Permissions.Production.Manage",
        );

        return Scaffold(
          appBar: ProductionAppBar(
            controller: _controller,
            canManage: canManage,
          ),
          body: ProductionPageBody(controller: _controller),
        );
      },
    );
  }
}
