.PHONY: run-dev run-staging run-prod gen watch clean test test-integration lint format build-apk-prod build-ipa-prod

run-dev:
	flutter run --flavor dev -t lib/main_dev.dart

run-staging:
	flutter run --flavor staging -t lib/main_staging.dart

run-prod:
	flutter run --flavor prod -t lib/main_prod.dart

gen:
	dart run build_runner build --delete-conflicting-outputs

watch:
	dart run build_runner watch --delete-conflicting-outputs

clean:
	flutter clean && rm -rf build/

test:
	flutter test --coverage

test-integration:
	flutter test integration_test

lint:
	flutter analyze

format:
	dart format --set-exit-if-changed lib test

build-apk-prod:
	flutter build apk --flavor prod -t lib/main_prod.dart --release

build-ipa-prod:
	flutter build ipa --flavor prod -t lib/main_prod.dart --release
