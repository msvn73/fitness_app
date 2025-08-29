import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsRepository {
  static final SupabaseClient _sb = Supabase.instance.client;

  static Future<Map<String, dynamic>?> getSettings() async {
    final res = await _sb.from('settings').select().limit(1).maybeSingle();
    return res;
  }

  static Future<void> upsertSettings({
    String? theme, // 'system' | 'light' | 'dark'
    String? language, // 'tr' | ...
    String? units, // 'metric' | 'imperial'
  }) async {
    await _sb.from('settings').upsert({
      if (theme != null) 'theme': theme,
      if (language != null) 'language': language,
      if (units != null) 'units': units,
    });
  }
}


