import 'dart:convert';
import 'dart:typed_data';

import 'package:customer_app/core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _MockAdapter implements HttpClientAdapter {
  _MockAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options) handler;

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

ResponseBody _jsonBody(int status, Map<String, dynamic> body) {
  return ResponseBody.fromString(
    jsonEncode(body),
    status,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );
}

void main() {
  AppTheme.configureTestFonts();

  group('AppValidators', () {
    test('normalizes Indian mobile numbers and validates strict +91 rules', () {
      expect(AppValidators.normalizeIndianMobile('9876543210'), '+919876543210');
      expect(AppValidators.normalizeIndianMobile('919876543210'), '+919876543210');
      expect(AppValidators.mobileNumber('9876543210'), isNull);
      expect(AppValidators.mobileNumber('12345'), isNotNull);
      expect(AppValidators.mobileNumber('9876543210', requirePlus91Prefix: true), isNotNull);
      expect(AppValidators.mobileNumber('+919876543210', requirePlus91Prefix: true), isNull);
    });

    test('validates OTP, PIN, coordinates, and codes', () {
      expect(AppValidators.otp('123456'), isNull);
      expect(AppValidators.otp('12345'), isNotNull);
      expect(AppValidators.postalCode('560038'), isNull);
      expect(AppValidators.postalCode('5600'), isNotNull);
      expect(AppValidators.coordinate('12.9716', isLatitude: true), isNull);
      expect(AppValidators.coordinate('99.0', isLatitude: true), isNotNull);
      expect(AppValidators.uppercaseCode('PAN_CARD', label: 'Code'), isNull);
      expect(AppValidators.uppercaseCode('pan-card', label: 'Code'), isNotNull);
    });
  });

  group('ApiClient Error Mapping & Decoding', () {
    test('maps HTTP 422 validation issues and 403 forbidden accurately', () async {
      final storage = MemoryTokenStorage();
      await storage.saveSession(accessToken: 'tok_1', activeRole: 'CUSTOMER');

      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
      dio.httpClientAdapter = _MockAdapter((options) async {
        if (options.path.contains('val-error')) {
          return _jsonBody(422, {
            'success': false,
            'message': 'Request validation failed',
            'data': [
              {'field': 'postalCode', 'message': 'Invalid PIN'},
            ],
          });
        }
        return _jsonBody(403, {
          'success': false,
          'message': 'Forbidden role',
        });
      });

      final client = ApiClient(tokenStorage: storage, dio: dio);

      await expectLater(
        () => client.post('/val-error', parser: (d) => d),
        throwsA(isA<ValidationException>().having((e) => e.issues.length, 'issues', 1)),
      );

      await expectLater(
        () => client.get('/forbidden', parser: (d) => d),
        throwsA(isA<ForbiddenException>()),
      );
    });

    test('AppEnv runtime host override strips trailing slashes and /api/v1 cleanly', () async {
      AppEnv.setRuntimeHost('http://127.0.0.1:5000/api/v1/');
      expect(AppEnv.apiBaseUrl, 'http://127.0.0.1:5000/api/v1');
      expect(AppEnv.socketBaseUrl, 'http://127.0.0.1:5000');
      AppEnv.setRuntimeHost(null);

      final mem = MemoryTokenStorage();
      await mem.setCustomServerUrl('http://192.168.1.12:5000');
      expect(await mem.getCustomServerUrl(), 'http://192.168.1.12:5000');
    });
  });

  group('Shared UI Kit Widgets (Light & Dark)', () {
    testWidgets('renders AppButton loading/disabled state, StatusBadge, and ErrorRetryView', (tester) async {
      var retryCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          darkTheme: AppTheme.dark(useGoogleFonts: false),
          themeMode: ThemeMode.dark,
          home: Scaffold(
            body: Column(
              children: [
                AppButton(label: 'Submitting', isLoading: true, onPressed: () {}),
                const StatusBadge(status: 'APPROVED'),
                ErrorRetryView(
                  error: const NetworkException('No connection'),
                  onRetry: () => retryCount++,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Approved'), findsOneWidget);
      expect(find.text('Connection Issue'), findsOneWidget);

      await tester.tap(find.text('Try Again'));
      expect(retryCount, 1);
    });

    testWidgets('verifies exact light palette tokens, gradients, button variants, and status colors',
        (tester) async {
      const c = AppSemanticColors.light;
      expect(c.primary, const Color(0xFF2563EB));
      expect(c.primaryHover, const Color(0xFF1D4ED8));
      expect(c.secondary, const Color(0xFF14B8A6));
      expect(c.accent, const Color(0xFFF59E0B));
      expect(c.success, const Color(0xFF22C55E));
      expect(c.warning, const Color(0xFFF59E0B));
      expect(c.danger, const Color(0xFFEF4444));
      expect(c.background, const Color(0xFFF8FAFC));
      expect(c.surface, const Color(0xFFFFFFFF));
      expect(c.card, const Color(0xFFFFFFFF));
      expect(c.border, const Color(0xFFE2E8F0));
      expect(c.divider, const Color(0xFFCBD5E1));
      expect(c.textPrimary, const Color(0xFF0F172A));
      expect(c.textSecondary, const Color(0xFF475569));
      expect(c.disabled, const Color(0xFF94A3B8));
      expect(c.icon, const Color(0xFF334155));
      expect(
        AppGradients.primary.colors,
        const [Color(0xFF2563EB), Color(0xFF14B8A6)],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          home: Builder(
            builder: (ctx) {
              expect(StatusBadge.colorForStatus(ctx, 'PENDING'), const Color(0xFFF59E0B));
              expect(StatusBadge.colorForStatus(ctx, 'ACCEPTED'), const Color(0xFF2563EB));
              expect(StatusBadge.colorForStatus(ctx, 'ASSIGNED'), const Color(0xFF06B6D4));
              expect(StatusBadge.colorForStatus(ctx, 'PARTNER_ON_THE_WAY'), const Color(0xFF8B5CF6));
              expect(StatusBadge.colorForStatus(ctx, 'ARRIVED'), const Color(0xFF0EA5E9));
              expect(StatusBadge.colorForStatus(ctx, 'IN_PROGRESS'), const Color(0xFFF97316));
              expect(StatusBadge.colorForStatus(ctx, 'COMPLETED'), const Color(0xFF22C55E));
              expect(StatusBadge.colorForStatus(ctx, 'CANCELLED'), const Color(0xFFEF4444));
              expect(StatusBadge.colorForStatus(ctx, 'REFUNDED'), const Color(0xFF64748B));

              return Scaffold(
                body: Column(
                  children: [
                    AppButton(label: 'Primary', onPressed: () {}),
                    AppButton(
                      label: 'Secondary',
                      variant: AppButtonVariant.secondary,
                      onPressed: () {},
                    ),
                    AppButton(
                      label: 'Danger',
                      variant: AppButtonVariant.danger,
                      onPressed: () {},
                    ),
                    AppButton(
                      label: 'Success',
                      variant: AppButtonVariant.success,
                      onPressed: () {},
                    ),
                    const StatusBadge(status: 'PARTNER_ON_THE_WAY'),
                  ],
                ),
              );
            },
          ),
        ),
      );

      expect(find.text('Primary'), findsOneWidget);
      expect(find.text('Secondary'), findsOneWidget);
      expect(find.text('Danger'), findsOneWidget);
      expect(find.text('Success'), findsOneWidget);
    });

    testWidgets('OtpCodeBoxes renders 6 boxes, autofills via controller, and validates incomplete input',
        (tester) async {
      final ctrl = TextEditingController();
      final formKey = GlobalKey<FormState>();
      String? completed;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: formKey,
                child: OtpCodeBoxes(
                  controller: ctrl,
                  autofocus: false,
                  validator: AppValidators.otp,
                  onCompleted: (v) => completed = v,
                ),
              ),
            ),
          ),
        ),
      );

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Enter the 6-digit OTP'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '123456');
      await tester.pump();
      expect(completed, '123456');
      expect(formKey.currentState!.validate(), isTrue);
      for (final ch in ['1', '2', '3', '4', '5', '6']) {
        expect(find.text(ch), findsOneWidget);
      }

      ctrl.dispose();
    });

    testWidgets('WelcomeShowcaseView navigates cleanly across 3 slides and triggers finish CTA',
        (tester) async {
      var finished = false;
      final slides = List.generate(
        3,
        (i) => WelcomeSlideData(
          badgeLabel: 'Badge ${i + 1}',
          statPill: 'Stat ${i + 1}',
          statIcon: Icons.verified_rounded,
          imageUrl: 'https://invalid.example.test/slide_$i.jpg',
          fallbackIcon: Icons.star_rounded,
          title: 'Welcome Title ${i + 1}',
          subtitle: 'Welcome subtitle ${i + 1}',
          features: const [
            WelcomeFeatureItem(
              icon: Icons.check_circle_outline,
              title: 'Feature One',
              subtitle: 'Clean feature detail',
            ),
          ],
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          home: WelcomeShowcaseView(
            slides: slides,
            finalCtaLabel: 'Start Now',
            onFinish: () => finished = true,
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('Step 1 of 3'), findsOneWidget);
      expect(find.text('Welcome Title 1'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Step 2 of 3'), findsOneWidget);
      expect(find.text('Welcome Title 2'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Step 3 of 3'), findsOneWidget);
      expect(find.text('Welcome Title 3'), findsOneWidget);

      await tester.tap(find.text('Start Now'));
      expect(finished, isTrue);
    });

    test('AuthBloc initializes unauthenticated when no token stored and ThemeCubit updates mode',
        () async {
      final storage = MemoryTokenStorage();
      final client = ApiClient(tokenStorage: storage, dio: Dio());
      final socket = SocketService(tokenStorage: storage);
      final authRepo = AuthRepository(client);
      final bloc = AuthBloc(storage: storage, authRepo: authRepo, socketService: socket);
      final themeCubit = ThemeCubit(storage);

      expect(bloc.state.status, AuthStatus.unknown);
      bloc.initialize();
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<AuthSessionState>().having((s) => s.status, 'status', AuthStatus.unauthenticated),
        ),
      );

      await themeCubit.setThemeMode(ThemeMode.dark);
      expect(themeCubit.state, ThemeMode.dark);

      await bloc.close();
      await themeCubit.close();
      socket.dispose();
    });

    testWidgets('AppBackButton and AppBottomNavBar render badges and handle taps cleanly',
        (tester) async {
      var selected = 0;
      var backed = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          home: StatefulBuilder(
            builder: (ctx, setState) => Scaffold(
              appBar: AppBar(
                leading: AppBackButton(onPressed: () => backed = true),
                title: const Text('Header'),
              ),
              body: const SectionHeader(
                title: 'Bookings',
                icon: Icons.receipt_long_rounded,
                count: 3,
              ),
              bottomNavigationBar: AppBottomNavBar(
                currentIndex: selected,
                onTap: (i) => setState(() => selected = i),
                items: const [
                  AppBottomNavItem(
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home_rounded,
                    label: 'Home',
                  ),
                  AppBottomNavItem(
                    icon: Icons.notifications_outlined,
                    selectedIcon: Icons.notifications_rounded,
                    label: 'Updates',
                    badgeCount: 4,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(AppBackButton));
      expect(backed, isTrue);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('4'), findsOneWidget);

      await tester.tap(find.text('Updates'));
      await tester.pumpAndSettle();
      expect(selected, 1);
    });
  });
}
