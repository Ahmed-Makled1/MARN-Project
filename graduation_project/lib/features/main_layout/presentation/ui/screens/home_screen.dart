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
import 'package:easy_localization/easy_localization.dart';
import 'package:MARN/core/localization/locale_keys.dart';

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
              hintText: LocaleKeys.mainLayoutHomeSearchProperties.tr(),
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
                        Expanded(
                          child: RefreshIndicator(
                            color: AppColors.primary,
                            onRefresh: () async {
                              context
                                  .read<PropertyCubit>()
                                  .searchProperties(searchParams);
                            },
                            child: ListView.builder(
                              itemCount: searchedProperties.length + 1,
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  return _title(
                                    LocaleKeys.mainLayoutHomeSearchResult.tr(),
                                  );
                                }

                                final property = searchedProperties[index - 1];

                                return PropertyCard(
                                  property: property,
                                  index: index - 1,
                                );
                              },
                            ),
                          ),
                        ),
                      ],

                      if (state is PropertyRecommendedPropertiesSuccess) ...[
                        Expanded(
                          child: RefreshIndicator(
                            color: AppColors.primary,
                            onRefresh: () async {
                              context
                                  .read<PropertyCubit>()
                                  .recommendedProperties(
                                    PropertySearchParameters(),
                                  );
                            },
                            child: ListView.builder(
                              itemCount: recommendedProperties.length + 1,
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  return _title(
                                    LocaleKeys
                                        .mainLayoutHomeRecommendedForYou
                                        .tr(),
                                  );
                                }

                                final property =
                                    recommendedProperties[index - 1];

                                return PropertyCard(
                                  property: property,
                                  index: index - 1,
                                );
                              },
                            ),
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

  Widget _title(String text) {
    return SizedBox(
      child: Center(child: Text(text, style: AppTextStyles.titleMedium)),
    );
  }
}
