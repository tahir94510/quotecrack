import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../services/purchases/purchase_service.dart';
import '../state/economy_controller.dart';

/// Asks the store for an earlier purchase and always ends with an answer.
///
/// A found purchase arrives through the store's stream and unlocks Premium by
/// itself. When there is none the store says nothing at all, so after a moment
/// the player is told, instead of being left with "checking…".
Future<void> restorePurchases(BuildContext context) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final economy = context.read<EconomyController>();
  final purchases = context.read<PurchaseService>();
  void say(String text) => messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));

  say(l10n.checkingPurchases);
  await purchases.restore();
  await Future<void>.delayed(const Duration(seconds: 4));
  if (!economy.premium && messenger.mounted) say(l10n.noPurchaseFound);
}
