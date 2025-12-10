
import 'package:get_it/get_it.dart';

import '../../services/connection_manager.dart';
import '../../services/notification_manager.dart';
import '../network/network_api_service.dart';
import '../socket/socket_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(() => NetworkServicesApi());
  sl.registerFactory(() => NotificationService());
  sl.registerFactory(() => SocketService());

  sl.registerLazySingleton<ConnectivityService>(() => ConnectivityService());

  // /// Remote Data Sources
  // sl.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSource());
  // sl.registerLazySingleton<StoreRemoteDataSource>(() => StoreRemoteDataSource());
  // sl.registerLazySingleton<CategoryRemoteDataSource>(() => CategoryRemoteDataSource());
  // sl.registerLazySingleton<ProductRemoteDataSource>(() => ProductRemoteDataSource());
  // sl.registerLazySingleton<BaseRemoteDataSource>(() => BaseRemoteDataSource());
  // sl.registerLazySingleton<DrawerCategoryRemoteDataSource>(() => DrawerCategoryRemoteDataSource());
  // sl.registerLazySingleton<CartRemoteDataSource>(() => CartRemoteDataSource());
  // sl.registerLazySingleton<AccountRemoteDataSource>(() => AccountRemoteDataSource());
  // sl.registerLazySingleton<InformationRemoteDataSource>(() => InformationRemoteDataSource());
  // sl.registerLazySingleton<SearchRemoteDataSource>(() => SearchRemoteDataSource());
  // sl.registerLazySingleton<ChatRemoteDataSource>(() => ChatRemoteDataSource());
  //
  //
  // /// Repository Implementation
  // sl.registerLazySingleton(() => BaseRepositoryImpl(baseRemoteDataSource: sl<BaseRemoteDataSource>()));
  // sl.registerLazySingleton(() => HomeRepositoryImpl(homeRemoteDataSource: sl<HomeRemoteDataSource>()));
  // sl.registerLazySingleton(() => CategoryRepositoryImpl(categoryRemoteDataSource: sl<CategoryRemoteDataSource>()));
  // sl.registerLazySingleton(() => ProductRepositoryImpl(productRemoteDataSource: sl()));
  // sl.registerLazySingleton(() => CartRepositoryImpl(cartRemoteDataSource: sl<CartRemoteDataSource>()));
  // sl.registerLazySingleton(() => AccountRepositoryImpl(accountRemoteDataSource: sl<AccountRemoteDataSource>()));
  // sl.registerLazySingleton(() => StoreRepositoryImpl(storeRemoteDataSource: sl<StoreRemoteDataSource>()));
  // sl.registerLazySingleton(() => DrawerCategoryRepositoryImpl(drawerCategoryRemoteDataSource: sl<DrawerCategoryRemoteDataSource>()));
  // sl.registerLazySingleton(() => InformationRepositoryImpl(remoteDataSource: sl<InformationRemoteDataSource>()));
  // sl.registerLazySingleton(() => SearchRepositoryImpl(remoteDataSource: sl<SearchRemoteDataSource>()));
  // sl.registerLazySingleton(() => ChatRepositoryImpl(chatRemoteDataSource: sl<ChatRemoteDataSource>()));
  //
  //
  //
  //
  // /// Use cases
  // sl.registerLazySingleton(() => GetHomeDataUseCase(homeRepositoryImpl: sl<HomeRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetCategoryDataUseCase(categoryRepositoryImpl: sl<CategoryRepositoryImpl>()));
  // sl.registerLazySingleton(() => SimilarCatUseCase.GetSimilarProductsUseCase(categoryRepositoryImpl: sl<CategoryRepositoryImpl>()));
  // sl.registerLazySingleton(() => SimilarBaseUseCase.GetSimilarProductsUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetProductDetailDataUseCase(productRepositoryImpl: sl<ProductRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetAdditionalProductDetailUseCase(productRepositoryImpl: sl<ProductRepositoryImpl>()));
  // sl.registerLazySingleton(() => CheckPinCodeUseCase(productRepositoryImpl: sl<ProductRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetProductReviewsUseCase(productRepositoryImpl: sl<ProductRepositoryImpl>()));
  // sl.registerLazySingleton(() => LoadMoreProductsUseCase(categoryRepositoryImpl: sl<CategoryRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetCategoryFiltersUseCase(categoryRepositoryImpl: sl<CategoryRepositoryImpl>()));
  // sl.registerLazySingleton(() => ApplyFilterUseCase(categoryRepositoryImpl: sl<CategoryRepositoryImpl>()));
  // sl.registerLazySingleton(() => CheckUserUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => SendOtpUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetCartDataUseCases(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => UpdateCartUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetAllCouponUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => RemoveCartProductUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetRxpKeysUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddOrderUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetOrderByIdUseCase(cartRepository: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => VerifyPaymentUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddCartLeadUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetPinCodeDetailsUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetGstDataUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetCouponOtpUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => CartUseCases(getCartDataUseCases: sl<GetCartDataUseCases>(),updateCartUseCase: sl<UpdateCartUseCase>(),getAllCouponUseCase: sl<GetAllCouponUseCase>(), removeCartProductUseCase: sl<RemoveCartProductUseCase>(), getRxpKeysUseCase: sl<GetRxpKeysUseCase>(), addOrderUseCase: sl<AddOrderUseCase>(), getOrderByIdUseCase: sl<GetOrderByIdUseCase>(), verifyPaymentUseCase: sl<VerifyPaymentUseCase>(), addCartLeadUseCase: sl<AddCartLeadUseCase>(), getPinCodeDetailsUseCase: sl<GetPinCodeDetailsUseCase>(), getGstDataUseCase: sl<GetGstDataUseCase>(), getCouponOtpUseCase: sl<GetCouponOtpUseCase>()));
  // sl.registerLazySingleton(() => VerifyOtpUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => RegisterUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetRecentlyViewedUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddToWishlistUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetWishlistUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => RemoveFromWishlistUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetUserCartUseCase(cartRepositoryImpl: sl<CartRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddToCartUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetAccountDataUseCase(accountRepositoryImpl: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetAllAddressUseCase(accountRepositoryImpl: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddProductReviewUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetAppConfigUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => VersionCheckUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddRequestACallBackLeadUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddStoreVisitLeadUseCase(baseRepositoryImpl: sl<BaseRepositoryImpl>()));
  // sl.registerLazySingleton(() => BaseUseCases(checkUserUseCase: sl<CheckUserUseCase>(), sendOtpUseCase: sl<SendOtpUseCase>(),verifyOtpUseCase: sl<VerifyOtpUseCase>(),registerUseCase: sl<RegisterUseCase>(), getRecentlyViewedUseCase: sl<GetRecentlyViewedUseCase>(), addToWishlistUseCase: sl<AddToWishlistUseCase>(), getWishlistUseCase: sl<GetWishlistUseCase>(),removeFromWishlistUseCase: sl<RemoveFromWishlistUseCase>(), getUserCartUseCase: sl<GetUserCartUseCase>(),addToCartUseCase: sl<AddToCartUseCase>(),getDrawerCategories: sl<GetDrawerCategoriesUseCase>(),getDrawerCategoryUseCase: sl<GetDrawerCategoryUseCase>() , getSimilarProductsUseCase: sl<SimilarBaseUseCase.GetSimilarProductsUseCase>(), addProductReviewUseCase: sl<AddProductReviewUseCase>(), getAppConfigUseCase: sl<GetAppConfigUseCase>(),versionCheckUseCase: sl<VersionCheckUseCase>(), addRequestACallBackLead: sl<AddRequestACallBackLeadUseCase>(),addStoreVisitLeadUseCase: sl<AddStoreVisitLeadUseCase>()));
  // sl.registerLazySingleton(() => CategoryPageUseCases(getCategoryData: sl<GetCategoryDataUseCase>(), getSimilarProductsUseCase: sl<SimilarCatUseCase.GetSimilarProductsUseCase>(), loadMoreProductsUseCase: sl<LoadMoreProductsUseCase>(), getCategoryFiltersUseCase: sl<GetCategoryFiltersUseCase>(), applyFilterUseCase: sl<ApplyFilterUseCase>()));
  // sl.registerLazySingleton(() => AddPinCodeLeadUseCase(productRepositoryImpl: sl<ProductRepositoryImpl>()));
  // sl.registerLazySingleton(() => AddPriceDropLeadUseCase(productRepositoryImpl: sl<ProductRepositoryImpl>()));
  // sl.registerLazySingleton(() => ProductUseCases(getProductDetailData: sl(), getProductAdditionalData: sl(), checkPinCodeUseCase: sl(), getSimilarProductsUseCase: sl(), getProductReviewsUseCase: sl(), addPinCodeLeadUseCase: sl<AddPinCodeLeadUseCase>(), addPriceDropLeadUseCase: sl<AddPriceDropLeadUseCase>()));
  // sl.registerLazySingleton(() => AddAddressUseCase(accountRepositoryImpl: sl()));
  // sl.registerLazySingleton(() => DeleteAddressUseCase(accountRepositoryImpl: sl()));
  // sl.registerLazySingleton(() => UpdateAddressUseCase(accountRepositoryImpl: sl()));
  // sl.registerLazySingleton(() => UpdateAccountDataUseCase(accountRepositoryImpl: sl()));
  // sl.registerLazySingleton(() => GetDrawerCategoriesUseCase(drawerCategoryRepositoryImpl: sl<DrawerCategoryRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetDrawerCategoryUseCase(drawerCategoryRepositoryImpl: sl<DrawerCategoryRepositoryImpl>()));
  // sl.registerLazySingleton(() => SearchStoresUseCase(storeRepositoryImpl: sl<StoreRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetStoreDataUseCase(storeRepositoryImpl: sl<StoreRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetWalletDataUseCase(accountRepositoryImpl: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetSupportFaqUseCase(accountRepositoryImpl: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => CreateTicketUseCase(accountRepository: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetOrdersUseCase(accountRepository: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => TrackOrderUseCase(accountRepositoryImpl: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetTicketsUseCase(accountRepositoryImpl: sl<AccountRepositoryImpl>()));
  // sl.registerLazySingleton(() => AccountUseCases( getAccountDataUseCase: sl<GetAccountDataUseCase>(), addAddressUseCase: sl<AddAddressUseCase>(), getAllAddressUseCase: sl<GetAllAddressUseCase>(),deleteAddressUseCase: sl<DeleteAddressUseCase>(), updateAccountDataUseCase: sl<UpdateAccountDataUseCase>(), updateAddressUseCase: sl<UpdateAddressUseCase>(), getWalletDataUseCase: sl<GetWalletDataUseCase>(), getSupportFaqUseCase: sl<GetSupportFaqUseCase>(), createTicketUseCase: sl<CreateTicketUseCase>(), getOrdersUseCase: sl<GetOrdersUseCase>(), trackOrderUseCase: sl<TrackOrderUseCase>(), getTicketsUseCase: sl<GetTicketsUseCase>()));
  // sl.registerLazySingleton(() => GetStoreDetailUseCase(storeRepositoryImpl: sl<StoreRepositoryImpl>()));
  // sl.registerLazySingleton(() => StoreUseCases(getStoreDataUseCase: sl<GetStoreDataUseCase>(), searchStoresUseCase: sl<SearchStoresUseCase>(),getStoreDetailData: sl<GetStoreDetailUseCase>()));
  // sl.registerLazySingleton(() => GetChatDataUseCase(chatRepositoryImpl: sl<ChatRepositoryImpl>()));
  // sl.registerLazySingleton(() => SendMessageUseCase(chatRepositoryImpl: sl<ChatRepositoryImpl>()));
  // sl.registerLazySingleton(() => ChatUseCases(getChatDataUseCase: sl<GetChatDataUseCase>(), sendMessageUseCase: sl<SendMessageUseCase>()));
  //
  //
  // sl.registerLazySingleton(() => GetSearchSuggestionsUseCase(searchRepositoryImpl: sl<SearchRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetSearchProductsUseCase(repository: sl<SearchRepositoryImpl>()));
  // sl.registerLazySingleton(() => GetTrendingSearchUseCase(repository: sl<SearchRepositoryImpl>()));
  // sl.registerLazySingleton(() => ApplySearchFilterUseCase(searchRepository: sl<SearchRepositoryImpl>()));
  // sl.registerLazySingleton(() => SearchUseCases(getSearchSuggestionsUseCase: sl<GetSearchSuggestionsUseCase>(), getSearchProductsUseCase: sl<GetSearchProductsUseCase>(), getTrendingSearchUseCase: sl<GetTrendingSearchUseCase>(), applySearchFilterUseCase: sl<ApplySearchFilterUseCase>()));
  //
  //
  //
  // /// Information
  // sl.registerLazySingleton(() => GetInfoPageUseCase(repository: sl<InformationRepositoryImpl>()));
  // sl.registerLazySingleton(() => InformationUseCases(getInfoPageUseCase: sl<GetInfoPageUseCase>()));
  //
  //
  // /// Bloc
  // sl.registerFactory(() => HomeBloc(homeDataUseCase: sl<GetHomeDataUseCase>()),);
  // sl.registerFactory(() => ProductDetailBloc(productUseCases: sl<ProductUseCases>()));
  // sl.registerFactory(() => CategoryBloc(categoryPageUseCases: sl<CategoryPageUseCases>()));
  // sl.registerLazySingleton(() => BaseBloc(baseUseCases: sl<BaseUseCases>(), productUseCases: sl<ProductUseCases>()));
  // sl.registerFactory(() => CartBloc(cartUseCases: sl<CartUseCases>(), accountUseCases: sl<AccountUseCases>()));
  // sl.registerLazySingleton(() => AccountBloc(accountUseCases: sl<AccountUseCases>(), cartUseCases: sl<CartUseCases>()));
  // sl.registerLazySingleton(() => StoreBloc(storeUseCases: sl<StoreUseCases>()));
  // sl.registerLazySingleton(() => InformationBloc(useCases: sl<InformationUseCases>()));
  // sl.registerLazySingleton(() => SearchBloc(searchUseCases: sl<SearchUseCases>()));
  // sl.registerFactory(() => ChatBloc(chatUseCases: sl<ChatUseCases>()));

}
