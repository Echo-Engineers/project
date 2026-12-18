import 'dart:io';

import 'src/generated/serverpod.dart';
import 'src/web/shopping_cart_route.dart';

void run(List<String> args) async {
  final pod = Serverpod(args);
  pod.webServer.addRoute(ShoppingCartRoute(), '/api/v1/**');
  final webDirectory = Directory('assets/web');
  pod.webServer.addRoute(
    SpaRoute(
      webDirectory,
      fallback: File('${webDirectory.path}/index.html'),
    ),
  );
  await pod.start();
}
