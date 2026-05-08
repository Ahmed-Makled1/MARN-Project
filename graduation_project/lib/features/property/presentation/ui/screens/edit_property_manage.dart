import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:MARN/features/property/presentation/ui/screens/add_property.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditPropertyManageScreen extends StatefulWidget {
  final int id;
  const EditPropertyManageScreen({super.key, required this.id});

  @override
  State<EditPropertyManageScreen> createState() =>
      _EditPropertyManageScreenState();
}

class _EditPropertyManageScreenState extends State<EditPropertyManageScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PropertyCubit, PropertyState>(
      listener: (context, state) {
        if (state is PropertyGetPropertyForEditSuccess) {
          buildSnackBar(
            context,
            message: "Property details loaded successfully",
            isError: false,
          );
        } else if (state is PropertyGetPropertyForEditFailure) {
          buildSnackBar(context, message: state.errorMessage, isError: true);
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            AddPropertyScreen(isEdit: true),
            if (state is PropertyGetPropertyForEditLoading) buildLoading(),
          ],
        );
      },
    );
  }
}
