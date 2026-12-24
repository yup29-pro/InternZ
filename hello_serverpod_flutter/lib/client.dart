import 'dart:async';

import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

// When you are running the app on a physical device, you need to set the
// server URL to the IP address of your computer. You can find the IP
// address by running `ipconfig` on Windows or `ifconfig` on Mac/Linux.
//
// You can set the variable when running or building your app like this:
// E.g. `flutter run --dart-define=SERVER_URL=https://api.example.com/`.
//
// Otherwise, the server URL is fetched from the assets/config.json file or
// defaults to http://$localhost:8080/ if not found.
const _defaultServerUrl = String.fromEnvironment(
  'SERVER_URL',
  defaultValue: 'https://internz-yashwanth.api.serverpod.space/',
);

/// Global Serverpod client and auth session manager.
late final Client client;

Future<void> initializeClient() async {
  client = Client(
    _defaultServerUrl,
    connectionTimeout: const Duration(seconds: 45),
  )
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  await client.authSessionManager.initialize();
}
