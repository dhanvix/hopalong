import 'dart:async';

import 'package:hopalong_client/hopalong_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

final serverUrl = getServerUrl();

/// Global Serverpod RPC client shared across HopAlong.
late final Client client;

/// The resolved API base URL used by [client] (for diagnostics/error text).
String resolvedServerUrl = '';

/// Ensures production `*.serverpod.space` web builds never fall back to localhost.
String _resolveSafeServerUrl(String configuredUrl) {
  final trimmed = configuredUrl.trim();
  final baseHost = Uri.base.host.toLowerCase();
  final isServerpodCloudWeb =
      baseHost.endsWith('.serverpod.space') && !baseHost.contains('.api.');

  final lowerConfigured = trimmed.toLowerCase();
  if (isServerpodCloudWeb &&
      (trimmed.isEmpty ||
          lowerConfigured.contains('localhost') ||
          lowerConfigured.contains('127.0.0.1'))) {
    final apiHost = baseHost.replaceFirst(
      '.serverpod.space',
      '.api.serverpod.space',
    );
    return 'https://$apiHost/';
  }

  return trimmed.endsWith('/') ? trimmed : '$trimmed/';
}

Future<void> initializeClient() async {
  resolvedServerUrl = _resolveSafeServerUrl(await serverUrl);
  client = Client(resolvedServerUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  unawaited(client.auth.initialize());
}
