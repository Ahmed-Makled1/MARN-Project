import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/property/domain/entities/card/viewer_property_card_entity.dart';
import 'package:MARN/features/property/domain/entities/property_search_parameters.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:MARN/features/property/presentation/ui/widgets/property_card.dart';
import 'package:MARN/features/property/presentation/ui/widgets/property_filter_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ViewerPropertyCardEntity> recommendedProperties = [];
  List<ViewerPropertyCardEntity> searchedProperties = [];

  PropertySearchParameters searchParams = PropertySearchParameters();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Fetch recommendedProperties list on init
    context.read<PropertyCubit>().recommendedProperties(
      PropertySearchParameters(),
    );
  }

  void _openFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.5,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return PropertyFilterBottomSheet(
              scrollController: scrollController,
              initialParams: searchParams,
              onApply: (params) {
                setState(() {
                  searchParams = params;
                });
                context.read<PropertyCubit>().searchProperties(searchParams);
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            SearchWidget(
              hintText: "Search Properties",
              controller: searchController,
              actionWidget: IconButton(
                icon: const Icon(Icons.filter_list, color: AppColors.primary),
                onPressed: _openFilterBottomSheet,
              ),
              onPressed: (value) {
                setState(() {
                  searchParams = PropertySearchParameters(
                    keyword: value,
                    city: searchParams.city,
                    type: searchParams.type,
                    rentalUnit: searchParams.rentalUnit,
                    sortBy: searchParams.sortBy,
                    minPrice: searchParams.minPrice,
                    maxPrice: searchParams.maxPrice,
                    minBedrooms: searchParams.minBedrooms,
                    minBathrooms: searchParams.minBathrooms,
                    isShared: searchParams.isShared,
                  );
                });
                context.read<PropertyCubit>().searchProperties(searchParams);
              },
              onPressedClose: () {
                context.read<PropertyCubit>().recommendedProperties(
                  PropertySearchParameters(),
                );
              },
            ),
            BlocConsumer<PropertyCubit, PropertyState>(
              listener: (context, state) {
                if (state is PropertySearchFailure) {
                  buildSnackBar(
                    context,
                    isError: true,
                    message: state.errorMessage,
                  );
                }
                if (state is PropertyRecommendedPropertiesFailure) {
                  buildSnackBar(
                    context,
                    isError: true,
                    message: state.errorMessage,
                  );
                }
                if (state is PropertySearchSuccess) {
                  searchedProperties = state.properties;
                }
                if (state is PropertyRecommendedPropertiesSuccess) {
                  recommendedProperties = state.properties;
                }
              },
              buildWhen: (previous, current) {
                return current is PropertySearchLoading ||
                    current is PropertySearchSuccess ||
                    current is PropertyRecommendedPropertiesLoading ||
                    current is PropertyRecommendedPropertiesSuccess;
              },
              builder: (context, state) {
                return Expanded(
                  child: Column(
                    children: [
                      if (state is PropertySearchLoading ||
                          state is PropertyRecommendedPropertiesLoading)
                        Expanded(child: Center(child: buildLoading())),
                      if (state is PropertySearchSuccess) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Text(
                            "Results",
                            style: AppTextStyles.titleMedium,
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: searchedProperties.length,
                            itemBuilder: (context, index) {
                              return PropertyCard(
                                property: searchedProperties[index],
                                index: index,
                              );
                            },
                          ),
                        ),
                      ],

                      if (state is PropertyRecommendedPropertiesSuccess) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Text(
                            "Recommended For You",
                            style: AppTextStyles.titleMedium,
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: recommendedProperties.length,
                            itemBuilder: (context, index) {
                              return PropertyCard(
                                property: recommendedProperties[index],
                                index: index,
                              );
                            },
                          ),
                        ),
                      ],
                    ],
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
