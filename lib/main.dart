import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'routes.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/signup_page.dart';
import 'features/auth/presentation/pages/dashboard_page.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'features/auth/presentation/bloc/auth_provider.dart';
import 'features/stats/presentation/bloc/stats_provider.dart';
import 'features/announcement/presentation/bloc/announcement_provider.dart';
import 'features/category/presentation/bloc/category_provider.dart';
import 'features/cart/presentation/bloc/cart_provider.dart';
import 'features/order/presentation/bloc/order_provider.dart';
import 'features/auth/domain/usecases/login.dart';
import 'features/auth/domain/usecases/signup.dart';
import 'features/auth/domain/usecases/update_profile.dart';
import 'features/auth/domain/usecases/update_password.dart';
import 'features/auth/domain/usecases/update_avatar.dart';
import 'features/announcement/domain/usecases/get_all_announcements.dart';
import 'features/announcement/domain/usecases/get_active_announcements.dart';
import 'features/announcement/domain/usecases/create_announcement.dart';
import 'features/announcement/domain/usecases/update_announcement.dart';
import 'features/announcement/domain/usecases/delete_announcement.dart';
import 'features/category/domain/usecases/get_all_categories.dart';
import 'features/category/domain/usecases/create_category.dart';
import 'features/category/domain/usecases/update_category.dart';
import 'features/category/domain/usecases/delete_category.dart';
import 'features/cart/domain/usecases/get_cart.dart';
import 'features/cart/domain/usecases/add_to_cart.dart';
import 'features/cart/domain/usecases/update_cart_item.dart';
import 'features/cart/domain/usecases/remove_from_cart.dart';
import 'features/cart/domain/usecases/clear_cart.dart';
import 'features/order/domain/usecases/create_order.dart';
import 'features/order/domain/usecases/get_my_orders.dart';
import 'features/order/domain/usecases/get_order_by_id.dart';
import 'features/order/domain/usecases/get_all_orders.dart';
import 'features/order/domain/usecases/update_order_status.dart';
import 'features/stats/domain/usecases/get_dashboard_stats.dart';
import 'features/menu/domain/usecases/get_all_products.dart';
import 'features/menu/domain/usecases/create_product.dart';
import 'features/menu/domain/usecases/update_product.dart';
import 'features/menu/domain/usecases/delete_product.dart';
import 'features/staff/presentation/pages/staff_dashboard.dart';
import 'features/customer/presentation/pages/customer_dashboard.dart';

import 'core/network/api_client.dart';
import 'features/auth/data/datasource/auth_remote_data_source.dart';
import 'features/auth/data/repository/auth_repository_impl.dart';
import 'features/announcement/data/datasource/announcement_remote_data_source.dart';
import 'features/announcement/data/repository/announcement_repository_impl.dart';
import 'features/category/data/datasource/category_remote_data_source.dart';
import 'features/category/data/repository/category_repository_impl.dart';
import 'features/cart/data/datasource/cart_remote_data_source.dart';
import 'features/cart/data/repository/cart_repository_impl.dart';
import 'features/order/data/datasource/order_remote_data_source.dart';
import 'features/order/data/repository/order_repository_impl.dart';
import 'features/stats/data/datasource/stats_remote_data_source.dart';
import 'features/stats/data/repository/stats_repository_impl.dart';
import 'features/menu/data/datasource/product_remote_data_source.dart';
import 'features/menu/data/repository/product_repository_impl.dart';
import 'features/menu/presentation/bloc/product_provider.dart';
import 'core/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final apiClient = ApiClient();
  
  final authRemoteDataSource = AuthRemoteDataSource(apiClient: apiClient);
  final authRepository = AuthRepositoryImpl(
    remoteDataSource: authRemoteDataSource,
  );

  final announcementRemoteDataSource = AnnouncementRemoteDataSource(apiClient: apiClient);
  final announcementRepository = AnnouncementRepositoryImpl(
    remoteDataSource: announcementRemoteDataSource,
  );

  final categoryRemoteDataSource = CategoryRemoteDataSource(apiClient);
  final categoryRepository = CategoryRepositoryImpl(categoryRemoteDataSource);

  final cartRemoteDataSource = CartRemoteDataSource(apiClient);
  final cartRepository = CartRepositoryImpl(cartRemoteDataSource);

  final orderRemoteDataSource = OrderRemoteDataSource(apiClient);
  final orderRepository = OrderRepositoryImpl(orderRemoteDataSource);

  final statsRemoteDataSource = StatsRemoteDataSource(apiClient);
  final statsRepository = StatsRepositoryImpl(statsRemoteDataSource);

  final productRemoteDataSource = ProductRemoteDataSource(apiClient);
  final productRepository = ProductRepositoryImpl(productRemoteDataSource);

  final loginUseCase = LoginUseCase(authRepository);
  final signupUseCase = SignupUseCase(authRepository);
  final updateProfileUseCase = UpdateProfileUseCase(authRepository);
  final updatePasswordUseCase = UpdatePasswordUseCase(authRepository);
  final updateAvatarUseCase = UpdateAvatarUseCase(authRepository);

  final getAllAnnouncementsUseCase = GetAllAnnouncementsUseCase(announcementRepository);
  final getActiveAnnouncementsUseCase = GetActiveAnnouncementsUseCase(announcementRepository);
  final createAnnouncementUseCase = CreateAnnouncementUseCase(announcementRepository);
  final updateAnnouncementUseCase = UpdateAnnouncementUseCase(announcementRepository);
  final deleteAnnouncementUseCase = DeleteAnnouncementUseCase(announcementRepository);

  final getAllCategoriesUseCase = GetAllCategoriesUseCase(categoryRepository);
  final createCategoryUseCase = CreateCategoryUseCase(categoryRepository);
  final updateCategoryUseCase = UpdateCategoryUseCase(categoryRepository);
  final deleteCategoryUseCase = DeleteCategoryUseCase(categoryRepository);

  final getCartUseCase = GetCartUseCase(cartRepository);
  final addToCartUseCase = AddToCartUseCase(cartRepository);
  final updateCartItemUseCase = UpdateCartItemUseCase(cartRepository);
  final removeFromCartUseCase = RemoveFromCartUseCase(cartRepository);
  final clearCartUseCase = ClearCartUseCase(cartRepository);

  final createOrderUseCase = CreateOrderUseCase(orderRepository);
  final getMyOrdersUseCase = GetMyOrdersUseCase(orderRepository);
  final getOrderByIdUseCase = GetOrderByIdUseCase(orderRepository);
  final getAllOrdersUseCase = GetAllOrdersUseCase(orderRepository);
  final updateOrderStatusUseCase = UpdateOrderStatusUseCase(orderRepository);

  final getDashboardStatsUseCase = GetDashboardStatsUseCase(statsRepository);

  final getAllProductsUseCase = GetAllProductsUseCase(productRepository);
  final createProductUseCase = CreateProductUseCase(productRepository);
  final updateProductUseCase = UpdateProductUseCase(productRepository);
  final deleteProductUseCase = DeleteProductUseCase(productRepository);

  runApp(MyApp(
    loginUseCase: loginUseCase,
    signupUseCase: signupUseCase,
    updateProfileUseCase: updateProfileUseCase,
    updatePasswordUseCase: updatePasswordUseCase,
    updateAvatarUseCase: updateAvatarUseCase,
    getAllAnnouncementsUseCase: getAllAnnouncementsUseCase,
    getActiveAnnouncementsUseCase: getActiveAnnouncementsUseCase,
    createAnnouncementUseCase: createAnnouncementUseCase,
    updateAnnouncementUseCase: updateAnnouncementUseCase,
    deleteAnnouncementUseCase: deleteAnnouncementUseCase,
    getAllCategoriesUseCase: getAllCategoriesUseCase,
    createCategoryUseCase: createCategoryUseCase,
    updateCategoryUseCase: updateCategoryUseCase,
    deleteCategoryUseCase: deleteCategoryUseCase,
    getCartUseCase: getCartUseCase,
    addToCartUseCase: addToCartUseCase,
    updateCartItemUseCase: updateCartItemUseCase,
    removeFromCartUseCase: removeFromCartUseCase,
    clearCartUseCase: clearCartUseCase,
    createOrderUseCase: createOrderUseCase,
    getMyOrdersUseCase: getMyOrdersUseCase,
    getOrderByIdUseCase: getOrderByIdUseCase,
    getAllOrdersUseCase: getAllOrdersUseCase,
    updateOrderStatusUseCase: updateOrderStatusUseCase,
    getDashboardStatsUseCase: getDashboardStatsUseCase,
    getAllProductsUseCase: getAllProductsUseCase,
    createProductUseCase: createProductUseCase,
    updateProductUseCase: updateProductUseCase,
    deleteProductUseCase: deleteProductUseCase,
  ));
}

class MyApp extends StatelessWidget {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final UpdatePasswordUseCase updatePasswordUseCase;
  final UpdateAvatarUseCase updateAvatarUseCase;
  final GetAllAnnouncementsUseCase getAllAnnouncementsUseCase;
  final GetActiveAnnouncementsUseCase getActiveAnnouncementsUseCase;
  final CreateAnnouncementUseCase createAnnouncementUseCase;
  final UpdateAnnouncementUseCase updateAnnouncementUseCase;
  final DeleteAnnouncementUseCase deleteAnnouncementUseCase;
  final GetAllCategoriesUseCase getAllCategoriesUseCase;
  final CreateCategoryUseCase createCategoryUseCase;
  final UpdateCategoryUseCase updateCategoryUseCase;
  final DeleteCategoryUseCase deleteCategoryUseCase;
  final GetCartUseCase getCartUseCase;
  final AddToCartUseCase addToCartUseCase;
  final UpdateCartItemUseCase updateCartItemUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final ClearCartUseCase clearCartUseCase;
  final CreateOrderUseCase createOrderUseCase;
  final GetMyOrdersUseCase getMyOrdersUseCase;
  final GetOrderByIdUseCase getOrderByIdUseCase;
  final GetAllOrdersUseCase getAllOrdersUseCase;
  final UpdateOrderStatusUseCase updateOrderStatusUseCase;
  final GetDashboardStatsUseCase getDashboardStatsUseCase;
  final GetAllProductsUseCase getAllProductsUseCase;
  final CreateProductUseCase createProductUseCase;
  final UpdateProductUseCase updateProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;

  const MyApp({
    Key? key,
    required this.loginUseCase,
    required this.signupUseCase,
    required this.updateProfileUseCase,
    required this.updatePasswordUseCase,
    required this.updateAvatarUseCase,
    required this.getAllAnnouncementsUseCase,
    required this.getActiveAnnouncementsUseCase,
    required this.createAnnouncementUseCase,
    required this.updateAnnouncementUseCase,
    required this.deleteAnnouncementUseCase,
    required this.getAllCategoriesUseCase,
    required this.createCategoryUseCase,
    required this.updateCategoryUseCase,
    required this.deleteCategoryUseCase,
    required this.getCartUseCase,
    required this.addToCartUseCase,
    required this.updateCartItemUseCase,
    required this.removeFromCartUseCase,
    required this.clearCartUseCase,
    required this.createOrderUseCase,
    required this.getMyOrdersUseCase,
    required this.getOrderByIdUseCase,
    required this.getAllOrdersUseCase,
    required this.updateOrderStatusUseCase,
    required this.getDashboardStatsUseCase,
    required this.getAllProductsUseCase,
    required this.createProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            loginUseCase: loginUseCase,
            signupUseCase: signupUseCase,
            updateProfileUseCase: updateProfileUseCase,
            updatePasswordUseCase: updatePasswordUseCase,
            updateAvatarUseCase: updateAvatarUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => StatsProvider(
            getDashboardStatsUseCase: getDashboardStatsUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => AnnouncementProvider(
            getAllAnnouncementsUseCase: getAllAnnouncementsUseCase,
            getActiveAnnouncementsUseCase: getActiveAnnouncementsUseCase,
            createAnnouncementUseCase: createAnnouncementUseCase,
            updateAnnouncementUseCase: updateAnnouncementUseCase,
            deleteAnnouncementUseCase: deleteAnnouncementUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => CategoryProvider(
            getAllCategoriesUseCase: getAllCategoriesUseCase,
            createCategoryUseCase: createCategoryUseCase,
            updateCategoryUseCase: updateCategoryUseCase,
            deleteCategoryUseCase: deleteCategoryUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(
            getCartUseCase: getCartUseCase,
            addToCartUseCase: addToCartUseCase,
            updateCartItemUseCase: updateCartItemUseCase,
            removeFromCartUseCase: removeFromCartUseCase,
            clearCartUseCase: clearCartUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => OrderProvider(
            createOrderUseCase: createOrderUseCase,
            getMyOrdersUseCase: getMyOrdersUseCase,
            getOrderByIdUseCase: getOrderByIdUseCase,
            getAllOrdersUseCase: getAllOrdersUseCase,
            updateOrderStatusUseCase: updateOrderStatusUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(
            getAllProductsUseCase: getAllProductsUseCase,
            createProductUseCase: createProductUseCase,
            updateProductUseCase: updateProductUseCase,
            deleteProductUseCase: deleteProductUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
        title: 'Foody',
        debugShowCheckedModeBanner: false,
        theme: themeProvider.getThemeData(),
        initialRoute: Routes.splash,
        routes: {
          Routes.splash: (_) => const SplashPage(),
          Routes.login: (_) => const LoginPage(),
          Routes.signup: (_) => const SignupPage(),
          Routes.dashboard: (_) => const DashboardPage(),
          Routes.staffDashboard: (_) => const StaffDashboard(),
          Routes.customerDashboard: (_) => const CustomerDashboard(),
        },
          );
        },
      ),
    );
  }
}
