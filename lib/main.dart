import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'src/app.dart';
import 'src/services/repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment('https://zxpxwdazgmooxyoazhno.supabase.co/rest/v1/');
  const anonKey = String.fromEnvironment('sb_publishable_ydo7i1usZEQXAjffCYxqpg_0uhC84Hp');
  final configured = url.isNotEmpty && anonKey.isNotEmpty;
  if (configured) {
    await Supabase.initialize(url: url, publishableKey: anonKey);
  }
  runApp(RinggitSavvyApp(repository: GameRepository(supabaseEnabled: configured)));
}
