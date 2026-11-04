import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'src/app.dart';
import 'src/services/repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment('SUPABASE_URL');
  const anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  final configured = url.isNotEmpty && anonKey.isNotEmpty;
  if (configured) {
    await Supabase.initialize(url: url, publishableKey: anonKey);
  }
  runApp(RinggitSavvyApp(repository: GameRepository(supabaseEnabled: configured)));
}
