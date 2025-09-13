import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:stripe_demo/main.dart';

class AppStrings {
  AppStrings._();
  static AppLocalizations get T =>
      AppLocalizations.of(navigationState.currentContext!)!;
}
