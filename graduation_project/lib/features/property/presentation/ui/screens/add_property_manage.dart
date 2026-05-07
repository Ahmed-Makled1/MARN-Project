import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:MARN/features/property/presentation/ui/screens/add_property.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddPropertyManageScreen extends StatefulWidget {
  const AddPropertyManageScreen({super.key});

  @override
  State<AddPropertyManageScreen> createState() =>
      _AddPropertyManageScreenState();
}

class _AddPropertyManageScreenState extends State<AddPropertyManageScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PropertyCubit, PropertyState>(
      listener: (context, state) {
        if (state is PropertyAddSuccess) {
          context.go(AppRoutes.mainLayoutScreen);
          buildSnackBar(context, message: state.message, isError: false);
        } else if (state is PropertyBecomeOwnerSuccess) {
          buildSnackBar(context, message: state.message, isError: false);
        } else if (state is PropertyFailure) {
          buildSnackBar(context, message: state.errorMessage, isError: true);
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            if (state is PropertyLoading) buildLoading(),
            AddPropertyScreen(),
          ],
        );
      },
    );
  }
}
