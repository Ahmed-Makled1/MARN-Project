// import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class ViewMyProfile extends StatelessWidget {
//   const ViewMyProfile({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: BlocBuilder<ProfileCubit, ProfileState>(
//           builder: (context, state) {
//             if (state is ProfileLoading) {
//               return Center(child: CircularProgressIndicator());
//             } else if (state is ProfileSuccess) {
//               return Center(child: Text('View My Profile'));
//             } else if (state is ProfileError) {
//               return Center(child: Text(state.errorMessage));
//             }
//             return Container();
//           },
//         ),
//       ),
//     );
//   }
// }
