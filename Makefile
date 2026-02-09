.PHONY: setup router run clean
default: setup

setup:
	flutter pub get

router:
	dart run build_runner build --delete-conflicting-outputs

run:
	flutter run

clean:
	flutter clean
	rm -rf .dart_tool build
