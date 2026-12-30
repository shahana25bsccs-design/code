/// Secure compile-time configuration for Supabase.
///
/// Credentials are supplied via `--dart-define` flags so no secret keys are
/// ever hardcoded or committed to source control:
///
/// ```bash
/// flutter run \
///   --dart-define=SUPABASE_URL=https://your-project.supabase.co \
///   --dart-define=SUPABASE_ANON_KEY=your-public-anon-key
/// ```
///
/// Never pass a `service_role` key to the client app.
abstract final class SupabaseConfig {
  static const String url = String.fromEnvironment('SUPABASE_URL');
  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  /// Returns `true` only when both URL and anon key are provided.
  static bool get isConfigured => url.trim().isNotEmpty && anonKey.trim().isNotEmpty;
}
