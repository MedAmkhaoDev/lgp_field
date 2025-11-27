import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/app.dart';

import 'package:lgp_field/core/services/location_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocationService.initializeService();

  runApp(const ProviderScope(child: FieldForceApp()));
}
