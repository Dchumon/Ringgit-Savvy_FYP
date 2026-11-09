import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'src/app.dart';
import 'src/services/repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://zxpxwdazgmooxyoazhno.supabase.co',
  );
  const publishableKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'sb_publishable_ydo7i1usZEQXAjffCYxqpg_0uhC84Hp',
  );
  final configured = url.isNotEmpty && publishableKey.isNotEmpty;
  if (configured) {
    await Supabase.initialize(url: url, publishableKey: publishableKey);
  }
  runApp(RinggitSavvyApp(repository: GameRepository(supabaseEnabled: configured)));
}
