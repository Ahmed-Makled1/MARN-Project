import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/property/domain/entities/property_edit_entity.dart';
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PropertyCubit>().getPropertyForEdit(propertyId: widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PropertyCubit, PropertyState>(
      listener: (context, state) {
        if (state is PropertyGetPropertyForEditFailure) {
          buildSnackBar(context, message: state.errorMessage, isError: true);
        } else if (state is PropertyEditSuccess) {
          buildSnackBar(context, message: state.message, isError: false);
          Navigator.of(context).pop();
        } else if (state is PropertyEditFailure) {
          buildSnackBar(context, message: state.errorMessage, isError: true);
        }
      },
      builder: (context, state) {
        // final bloc = context.read<PropertyCubit>();

        // Find if we already successfully loaded the property previously
        // If we did, we should still show the screen even if we are currently saving
        bool hasLoadedData = false;
        PropertyEditEntity? loadedProperty;

        if (state is PropertyGetPropertyForEditSuccess) {
          hasLoadedData = true;
          loadedProperty = state.property;
        } else if (state is PropertyEditLoading ||
            state is PropertyEditFailure ||
            state is PropertyEditSuccess) {
          // This implies we already loaded data. But since bloc doesn't cache it,
          // it might be tricky. Wait, BlocConsumer triggers build with the current state.
          // In EditPropertyManageScreen, `AddPropertyScreen` maintains its own `formState`.
          // So even if the parent rebuilds with `PropertyEditLoading`, `AddPropertyScreen` won't lose state
          // AS LONG AS we don't unmount it.
          // Actually, passing `loadedProperty` is only needed in `initState` of `AddPropertyScreen`.
          hasLoadedData = true;
          loadedProperty =
              null; // AddPropertyScreen will just reuse its initialized formState
        }

        if (hasLoadedData) {
          return Stack(
            children: [
              AddPropertyScreen(isEdit: true, propertyEdit: loadedProperty),
              if (state is PropertyEditLoading) buildLoading(),
            ],
          );
        } else if (state is PropertyGetPropertyForEditFailure) {
          return Scaffold(body: Center(child: Text(state.errorMessage)));
        }

        return Scaffold(body: Center(child: buildLoading()));
      },
    );
  }
}
