import 'package:ecomm/config/constants.dart';
import 'package:ecomm/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:ecomm/features/auth/data/repository/auth_repository_impl.dart';
import 'package:ecomm/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:ecomm/features/auth/domain/usecases/verify_use_case.dart';
import 'package:ecomm/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecomm/modules/admin/features/product/data/datasource/admin_product_remote_data_source.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_get_products_use_case.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_product_create_product_use_case.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_product_generate_s3_signed_url_use_case.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_product_use_cases.dart';
import 'package:ecomm/modules/admin/features/product/presentation/bloc/admin_product_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../features/auth/domain/usecases/login_use_case.dart';
import '../../modules/admin/features/product/data/repository/admin_product_repository_impl.dart';
import '../../services/connection_manager.dart';
import '../../services/notification_manager.dart';
import '../../services/session_manager.dart';
import '../network/network_api_service.dart';
import '../socket/socket_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ============================================================================
  // CORE SERVICES
  // ============================================================================

  // Session Manager (singleton) - Register and initialize
  sl.registerLazySingleton<SessionManager>(() => SessionManager.instance);

  // Initialize session manager to load persisted data from storage
  await sl<SessionManager>().initialize();

  // Network API Service with correct base URL
  sl.registerLazySingleton<NetworkServicesApi>(
        () => NetworkServicesApi(
      baseUrl: AppUrl.baseUrl,
    ),
  );

  // Other core services
  sl.registerFactory(() => NotificationService());
  sl.registerFactory(() => SocketService());
  sl.registerLazySingleton<ConnectivityService>(() => ConnectivityService());

  // ============================================================================
  // AUTH FEATURE
  // ============================================================================

  // Remote Data Source
  sl.registerLazySingleton(
        () => AuthRemoteDataSource(
      api: sl<NetworkServicesApi>(),
    ),
  );

  // Repository Implementation
  sl.registerLazySingleton(
        () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );

  // Use cases
  sl.registerLazySingleton(
        () => LoginUseCase(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton(
        () => VerifyUseCase(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton(
        () => AuthUseCases(
      loginUseCase: sl<LoginUseCase>(),
      verifyUseCase: sl<VerifyUseCase>(),
    ),
  );

  // Bloc - Will check for persisted session on creation
  sl.registerLazySingleton(
        () => AuthBloc(
      authUseCases: sl<AuthUseCases>(),
      sessionManager: sl<SessionManager>(),
    ),
  );



  // ============================================================================
  // ADMIN PRODUCT FEATURE
  // ============================================================================

  // Remote Data Source
  sl.registerLazySingleton(
        () => AdminProductRemoteDataSource(
      api: sl<NetworkServicesApi>(),
    ),
  );

  // Repository Implementation
  sl.registerLazySingleton(
        () => AdminProductRepositoryImpl(adminProductRemoteDataSource: sl<AdminProductRemoteDataSource>()),
  );

  // Use cases
  sl.registerLazySingleton(
        () => AdminProductCreateProductUseCase(adminProductRepositoryImpl: sl<AdminProductRepositoryImpl>())
  );
  sl.registerLazySingleton(
        () => AdminProductGenerateS3SignedUrlUseCase(adminProductRepositoryImpl: sl<AdminProductRepositoryImpl>())
  );
  sl.registerLazySingleton(() => AdminGetProductsUseCase(adminProductRepositoryImpl: sl<AdminProductRepositoryImpl>()));


  sl.registerLazySingleton(
        () => AdminProductUseCases(
            adminProductGenerateS3SignedUrlUseCase: sl<AdminProductGenerateS3SignedUrlUseCase>(),
            adminProductCreateProductUseCase: sl<AdminProductCreateProductUseCase>(),
          adminGetProductsUseCase: sl<AdminGetProductsUseCase>()
    ),
  );

  // Bloc - Will check for persisted session on creation
  sl.registerLazySingleton(
        () => AdminProductBloc(
      adminProductUseCases: sl<AdminProductUseCases>(),
          sessionManager: sl<SessionManager>(),
          api: sl<NetworkServicesApi>(),
    ),
  );
}



