import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_template/core/config/app_config.dart';
import 'package:flutter_app_template/features/auth/data/datasources/mock_auth_datasource.dart';
import 'package:flutter_app_template/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_app_template/features/auth/presentation/providers/auth_notifier.dart';
import 'package:flutter_app_template/features/auth/presentation/providers/auth_state.dart';
import 'package:flutter_app_template/features/auth/presentation/widgets/login_form.dart';
import '../../../../helpers/mocks.dart';

void main() {
  setUp(() => AppConfig.init(Flavor.dev));

  Widget makeWidget(ProviderContainer container) {
    return UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(
        home: Scaffold(body: LoginForm()),
      ),
    );
  }

  ProviderContainer makeContainer() {
    final storage = FakeSecureStorageService();
    final container = ProviderContainer(overrides: [
      authRepositoryProvider.overrideWith((_) => AuthRepositoryImpl(
            mock: MockAuthDataSource(),
            storage: storage,
          )),
    ]);
    addTearDown(container.dispose);
    return container;
  }

  testWidgets('shows email and password fields', (tester) async {
    final container = makeContainer();
    await tester.pumpWidget(makeWidget(container));
    await tester.pumpAndSettle();

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('shows validation error for empty fields', (tester) async {
    final container = makeContainer();
    await tester.pumpWidget(makeWidget(container));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Email is required'), findsOneWidget);
  });

  testWidgets('submits with valid credentials → authenticated state', (tester) async {
    final container = makeContainer();
    await container.read(authProvider.future);

    await tester.pumpWidget(makeWidget(container));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'test@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(container.read(authProvider).value, isA<Authenticated>());
  });
}
