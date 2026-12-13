import 'dart:convert';
import 'dart:typed_data';

import 'package:customer_app/core/core.dart';
import 'package:customer_app/features/auth/presentation/otp_screen.dart';
import 'package:customer_app/features/bookings/data/customer_bookings_repository.dart';
import 'package:customer_app/features/bookings/presentation/create_vehicle_rental_screen.dart';
import 'package:customer_app/features/catalog/data/catalog_repository.dart';
import 'package:customer_app/features/home/bloc/customer_cubits.dart';
import 'package:customer_app/features/home/presentation/home_tab.dart';
import 'package:customer_app/features/notifications/data/notifications_reviews_repository.dart';
import 'package:customer_app/features/profile/data/customer_profile_repository.dart';
import 'package:customer_app/main.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.handler);
  final Future<ResponseBody> Function(RequestOptions) handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) =>
      handler(options);
}

ResponseBody _json(Map<String, dynamic> body, [int status = 200]) =>
    ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {Headers.contentTypeHeader: ['application/json']},
    );

void main() {
  AppTheme.configureTestFonts();
  AppEnv.setRuntimeHost('http://127.0.0.1:5000');

  testWidgets('CustomerApp boots to 3 welcome screens, navigates to Login, and validates input',
      (tester) async {
    final services = CoreServices(storage: MemoryTokenStorage());
    await tester.pumpWidget(
      CustomerApp(useGoogleFonts: false, services: services),
    );

    await tester.pumpAndSettle();
    expect(find.text('Trusted Home Services'), findsOneWidget);
    expect(find.text('Step 1 of 3'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 2 of 3'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 3 of 3'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byType(AppBackButton), findsOneWidget);

    await tester.tap(find.text('Send OTP'));
    await tester.pump();
    expect(find.text('Enter your mobile number'), findsOneWidget);

    services.dispose();
  });

  testWidgets('OtpScreen renders 6 boxes, AppBackButton, and autofills from Dev OTP banner',
      (tester) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
    dio.httpClientAdapter = _StubAdapter((_) async => _json(
          {'success': false, 'message': 'Mock verification check', 'data': null},
          400,
        ));
    final storage = MemoryTokenStorage();
    final services = CoreServices(
      storage: storage,
      apiClient: ApiClient(tokenStorage: storage, dio: dio),
    );
    final authBloc = AuthBloc(
      storage: services.storage,
      authRepo: services.authRepository,
      socketService: services.socketService,
    );

    await tester.pumpWidget(
      RepositoryProvider<CoreServices>.value(
        value: services,
        child: BlocProvider<AuthBloc>.value(
          value: authBloc,
          child: MaterialApp(
            theme: AppTheme.light(useGoogleFonts: false),
            home: const OtpScreen(
              mobileNumber: '+919876543210',
              devMockOtp: '112233',
            ),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 650));
    expect(find.byType(OtpCodeBoxes), findsOneWidget);
    expect(find.byType(AppBackButton), findsOneWidget);

    await tester.tap(find.textContaining('Dev OTP: 112233'));
    await tester.pump(const Duration(milliseconds: 100));
    for (final d in ['1', '2', '3']) {
      expect(find.text(d), findsNWidgets(2));
    }

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() => authBloc.close());
    services.dispose();
  });

  testWidgets('HomeTab renders structured service cards & banner with BLoC state',
      (tester) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
    dio.httpClientAdapter = _StubAdapter((options) async {
      if (options.path.endsWith('/locations/cities')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': [
            {'id': '1', 'stateName': 'Karnataka', 'cityName': 'Bengaluru'},
          ],
        });
      }
      if (options.path.endsWith('/service-categories')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': [
            {'id': '1', 'categoryCode': 'AC', 'categoryName': 'AC & Appliances'},
          ],
        });
      }
      if (options.path.endsWith('/services')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': [
            {
              'id': '5',
              'serviceCategoryId': '1',
              'serviceCode': 'AC_CLEAN',
              'serviceName': 'Split AC Deep Cleaning',
              'durationMinutes': 60,
              'rateCards': [
                {
                  'id': '1',
                  'cityId': '1',
                  'visitingCharge': 100,
                  'baseServiceCharge': 500,
                }
              ],
            },
          ],
        });
      }
      return _json({
        'success': true,
        'message': 'OK',
        'data': [],
        'meta': {'total': 0, 'page': 1, 'limit': 20, 'totalPages': 1, 'unreadCount': 0},
      });
    });

    final client = ApiClient(tokenStorage: MemoryTokenStorage(), dio: dio);
    final locationsRepo = LocationsRepository(client);
    final catalogRepo = CatalogRepository(client);
    final bookingsRepo = CustomerBookingsRepository(client);
    final notifsRepo = NotificationsReviewsRepository(client);
    final profRepo = CustomerProfileRepository(client);

    final homeCubit = HomeCatalogCubit(
      locationsRepo: locationsRepo,
      catalogRepo: catalogRepo,
      bookingsRepo: bookingsRepo,
    );
    final notifsCubit = NotificationsCubit(notifsRepo);
    final navCubit = CustomerNavCubit();
    final profCubit = CustomerProfileCubit(
      profileRepo: profRepo,
      locationsRepo: locationsRepo,
    );
    await tester.runAsync(() => homeCubit.loadAll());

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: homeCubit),
          BlocProvider.value(value: notifsCubit),
          BlocProvider.value(value: navCubit),
          BlocProvider.value(value: profCubit),
        ],
        child: MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          home: const Scaffold(body: HomeTab()),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 650));
    expect(find.text('Bengaluru'), findsOneWidget);
    expect(find.text('Book by Service Mode'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Split AC Deep Cleaning'), findsOneWidget);

    await homeCubit.close();
    await notifsCubit.close();
    await navCubit.close();
    await profCubit.close();
  });

  test('CatalogRepository and CustomerBookingsRepository decode backend payloads cleanly',
      () async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
    dio.httpClientAdapter = _StubAdapter((options) async {
      if (options.path.endsWith('/services/estimate')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'bookingType': 'HOME_SERVICE',
            'currency': 'INR',
            'baseFare': 100,
            'itemsFare': 500,
            'taxesAndFees': 108,
            'totalFare': 708,
          },
        });
      }
      return _json({
        'success': true,
        'message': 'OK',
        'data': [
          {
            'id': '101',
            'bookingNumber': 'BK-20261212-ABC123',
            'customerId': '5',
            'serviceCategoryId': '1',
            'cityId': '1',
            'bookingType': 'HOME_SERVICE',
            'bookingStatus': 'REQUESTED',
            'scheduledAt': '2026-12-13T10:00:00.000Z',
            'pickupAddressId': '10',
            'createdAt': '2026-12-12T10:00:00.000Z',
            'updatedAt': '2026-12-12T10:00:00.000Z',
          }
        ],
        'meta': {'total': 1, 'page': 1, 'limit': 20, 'totalPages': 1},
      });
    });

    final client = ApiClient(tokenStorage: MemoryTokenStorage(), dio: dio);
    final est = await CatalogRepository(client).estimateFare(
      bookingType: 'HOME_SERVICE',
      cityId: '1',
      serviceCategoryId: '1',
      items: [
        {'serviceId': '5', 'quantity': 1}
      ],
    );
    expect(est.totalFare, 708);

    final list = await CustomerBookingsRepository(client).listBookings();
    expect(list.items.single.bookingNumber, 'BK-20261212-ABC123');
    expect(list.meta.total, 1);
  });

  testWidgets(
      'CreateVehicleRentalScreen derives serviceCategoryId from selected VehicleType and validates coupon',
      (tester) async {
    Map<String, dynamic>? capturedEstimateBody;
    Map<String, dynamic>? capturedCouponBody;
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
    dio.httpClientAdapter = _StubAdapter((options) async {
      if (options.path.endsWith('/locations/cities')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': [
            {'id': '1', 'stateName': 'Karnataka', 'cityName': 'Bengaluru'},
          ],
        });
      }
      if (options.path.endsWith('/services/categories')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': [
            {'id': '10', 'categoryCode': 'AC_REPAIR', 'categoryName': 'AC Repair'},
            {'id': '20', 'categoryCode': 'SHIFTING', 'categoryName': 'Shifting & Transport'},
          ],
        });
      }
      if (options.path.endsWith('/shifting/vehicle-types')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': [
            {
              'id': '7',
              'serviceCategoryId': '20',
              'typeCode': 'MINI_TRUCK',
              'typeName': 'Mini Truck',
              'capacityKg': 1000,
              'baseFare': 500,
              'perKmRate': 25,
              'perMinuteRate': 2,
            },
          ],
        });
      }
      if (options.path.endsWith('/services/coupons/validate')) {
        capturedCouponBody = Map<String, dynamic>.from(options.data as Map);
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'couponId': '9',
            'couponCode': 'WELCOME20',
            'discountType': 'PERCENTAGE',
            'discountAmount': 100,
            'finalAmountBeforeTax': 650,
          },
        });
      }
      if (options.path.endsWith('/services/estimate')) {
        capturedEstimateBody = Map<String, dynamic>.from(options.data as Map);
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'bookingType': 'VEHICLE_RENTAL',
            'currency': 'INR',
            'baseFare': 500,
            'distanceFare': 250,
            'discountAmount': 100,
            'taxesAndFees': 117,
            'totalFare': 767,
          },
        });
      }
      return _json({'success': true, 'message': 'OK', 'data': []});
    });

    final storage = MemoryTokenStorage();
    final client = ApiClient(tokenStorage: storage, dio: dio);
    final core = CoreServices(storage: storage, apiClient: client);
    final locationsRepo = LocationsRepository(client);
    final catalogRepo = CatalogRepository(client);
    final bookingsRepo = CustomerBookingsRepository(client);
    final homeCubit = HomeCatalogCubit(
      locationsRepo: locationsRepo,
      catalogRepo: catalogRepo,
      bookingsRepo: bookingsRepo,
    );
    final bookingsCubit = BookingsListCubit(bookingsRepo);

    await tester.runAsync(() => homeCubit.loadAll());

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<CoreServices>.value(value: core),
          RepositoryProvider<CatalogRepository>.value(value: catalogRepo),
          RepositoryProvider<CustomerBookingsRepository>.value(value: bookingsRepo),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<HomeCatalogCubit>.value(value: homeCubit),
            BlocProvider<BookingsListCubit>.value(value: bookingsCubit),
          ],
          child: MaterialApp(
            theme: AppTheme.light(useGoogleFonts: false),
            home: const CreateVehicleRentalScreen(),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Mini Truck (1000 kg)'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Coupon Code'),
      'welcome20',
    );
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(capturedCouponBody?['couponCode'], 'WELCOME20');

    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Estimate'));
    await tester.pumpAndSettle();
    expect(capturedEstimateBody?['serviceCategoryId'], '20');
    expect(capturedEstimateBody?['vehicleTypeId'], '7');

    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.textContaining('767'), findsOneWidget);

    await homeCubit.close();
    await bookingsCubit.close();
    core.dispose();
  });

  test('LocationsRepository.updateAddress sends PATCH to /users/me/addresses/:id',
      () async {
    String? method;
    String? path;
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
    dio.httpClientAdapter = _StubAdapter((options) async {
      method = options.method;
      path = options.path;
      return _json({
        'success': true,
        'message': 'OK',
        'data': {
          'id': '12',
          'userId': '5',
          'cityId': '1',
          'addressType': 'WORK',
          'addressLine1': 'Updated Tech Park',
          'postalCode': '560103',
          'latitude': 12.9352,
          'longitude': 77.6245,
          'isDefault': true,
        },
      });
    });

    final client = ApiClient(tokenStorage: MemoryTokenStorage(), dio: dio);
    final updated = await LocationsRepository(client).updateAddress(
      '12',
      {'addressLine1': 'Updated Tech Park', 'addressType': 'WORK'},
    );
    expect(method, 'PATCH');
    expect(path, '/users/me/addresses/12');
    expect(updated.addressLine1, 'Updated Tech Park');
    expect(updated.addressType, 'WORK');
  });
}
