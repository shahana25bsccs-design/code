import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../utils/supabase_config.dart';

/// Reusable Supabase service for authentication and database access.
///
/// Designed to keep THIRUVILA working gracefully even when backend
/// credentials (`SUPABASE_URL` / `SUPABASE_ANON_KEY`) are not configured.
class SupabaseService {
  SupabaseService._();

  static final SupabaseService instance = SupabaseService._();

  bool _isInitialized = false;

  /// Whether `--dart-define` Supabase credentials are present.
  bool get isConfigured => SupabaseConfig.isConfigured;

  /// Whether Supabase has been successfully initialized.
  bool get isInitialized => _isInitialized;

  /// Returns the active [SupabaseClient], or `null` if unconfigured/uninitialized.
  SupabaseClient? get client => _isInitialized ? Supabase.instance.client : null;

  /// Currently signed-in user, or `null` if signed out or unconfigured.
  User? get currentUser => client?.auth.currentUser;

  /// Whether a user session is currently active.
  bool get isAuthenticated => currentUser != null;

  /// Stream of authentication state changes, or an empty stream when offline.
  Stream<AuthState> get authStateChanges =>
      client?.auth.onAuthStateChange ?? const Stream<AuthState>.empty();

  /// Initializes Supabase if credentials are configured.
  ///
  /// Safe to call unconditionally in `main()` before `runApp()`. If credentials
  /// are missing or initialization fails, the app continues in offline mode.
  Future<void> initialize() async {
    if (_isInitialized) return;

    if (!SupabaseConfig.isConfigured) {
      debugPrint(
        'SupabaseService: credentials not configured. Running in offline mode.',
      );
      return;
    }

    try {
      await Supabase.initialize(
        url: SupabaseConfig.url,
        publishableKey: SupabaseConfig.anonKey,
      );
      _isInitialized = true;
      debugPrint('SupabaseService: initialized successfully.');
    } catch (error) {
      _isInitialized = false;
      debugPrint(
        'SupabaseService: initialization failed ($error). Continuing offline.',
      );
    }
  }

  /// Signs in a user using email and password.
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final activeClient = _requireClient();
    return activeClient.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// Creates a new user account using email and password.
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    Map<String, dynamic>? data,
  }) async {
    final activeClient = _requireClient();
    return activeClient.auth.signUp(
      email: email.trim(),
      password: password,
      data: data,
    );
  }

  /// Sends a password reset email to the given address.
  Future<void> resetPassword(String email) async {
    final activeClient = _requireClient();
    await activeClient.auth.resetPasswordForEmail(email.trim());
  }

  /// Signs out the current user session (no-op when unconfigured).
  Future<void> signOut() async {
    await client?.auth.signOut();
  }

  /// Returns a query builder for the given database [table].
  SupabaseQueryBuilder from(String table) {
    return _requireClient().from(table);
  }

  SupabaseClient _requireClient() {
    final activeClient = client;
    if (activeClient == null) {
      throw StateError(
        'Supabase is not configured. Provide SUPABASE_URL and '
        'SUPABASE_ANON_KEY via --dart-define.',
      );
    }
    return activeClient;
  }
}
