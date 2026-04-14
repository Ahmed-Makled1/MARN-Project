import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/features/auth/data/data_sources/api_auth_service.dart';
import 'package:MARN/features/auth/data/data_sources/auth_service.dart';
import 'package:MARN/features/auth/data/repositories/auth_repo_imple.dart';
import 'package:MARN/features/auth/domain/repositories/auth_repo.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/chat/data/data_sources/api_chat_service.dart';
import 'package:MARN/features/chat/data/data_sources/chat_service.dart';
import 'package:MARN/features/chat/data/repositories/chat_repo_imple.dart';
import 'package:MARN/features/chat/domain/repositories/chat_repo.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/chat_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // Networking
  getIt.registerSingleton<Dio>(Dio());
  getIt.registerSingleton<ApiService>(ApiService(getIt<Dio>()));

  // Auth Feature
  getIt.registerLazySingleton<AuthService>(
    () => ApiAuthService(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(authService: getIt<AuthService>()),
  );
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(authRepo: getIt<AuthRepo>()),
  );

  // Chat Feature
  getIt.registerLazySingleton<ChatService>(
    () => ApiChatService(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<ChatRepo>(
    () => ChatRepoImpl(chatService: getIt<ChatService>()),
  );
  getIt.registerFactory<ChatCubit>(
    () => ChatCubit(chatRepo: getIt<ChatRepo>()),
  );
}
