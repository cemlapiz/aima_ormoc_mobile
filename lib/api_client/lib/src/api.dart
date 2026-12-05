//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:built_value/serializer.dart';
import 'package:aima_api_client/src/serializers.dart';
import 'package:aima_api_client/src/auth/api_key_auth.dart';
import 'package:aima_api_client/src/auth/basic_auth.dart';
import 'package:aima_api_client/src/auth/bearer_auth.dart';
import 'package:aima_api_client/src/auth/oauth.dart';
import 'package:aima_api_client/src/api/auth_api.dart';
import 'package:aima_api_client/src/api/blood_drive_api.dart';
import 'package:aima_api_client/src/api/blood_request_api.dart';
import 'package:aima_api_client/src/api/contact_api.dart';
import 'package:aima_api_client/src/api/donor_profile_api.dart';
import 'package:aima_api_client/src/api/donor_request_api.dart';
import 'package:aima_api_client/src/api/facility_api.dart';
import 'package:aima_api_client/src/api/help_api.dart';
import 'package:aima_api_client/src/api/location_sharing_api.dart';
import 'package:aima_api_client/src/api/notification_api.dart';
import 'package:aima_api_client/src/api/notification_choices_api.dart';
import 'package:aima_api_client/src/api/password_api.dart';
import 'package:aima_api_client/src/api/push_token_api.dart';
import 'package:aima_api_client/src/api/terms_api.dart';

class AimaApiClient {
  static const String basePath = r'http://localhost/api';

  final Dio dio;
  final Serializers serializers;

  AimaApiClient({
    Dio? dio,
    Serializers? serializers,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : this.serializers = serializers ?? standardSerializers,
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  /// Removes the OAuth token associated with the given [name].
  ///
  /// If no [OAuthInterceptor] is registered or no token exists for the given
  /// [name], this method has no effect.
  void removeOAuthToken(String name) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens.remove(name);
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  /// Removes the bearer authentication token associated with the given [name].
  ///
  /// If no [BearerAuthInterceptor] is registered or no token exists for the
  /// given [name], this method has no effect.
  void removeBearerAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens.remove(name);
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  /// Removes the basic authentication credentials associated with the given [name].
  ///
  /// If no [BasicAuthInterceptor] is registered or no credentials exist for the
  /// given [name], this method has no effect.
  void removeBasicAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo.remove(name);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Removes the API key associated with the given [name].
  ///
  /// If no [ApiKeyAuthInterceptor] is registered or no API key exists for the
  /// given [name], this method has no effect.
  void removeApiKey(String name) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys.remove(name);
    }
  }

  /// Get AuthApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuthApi getAuthApi() {
    return AuthApi(dio, serializers);
  }

  /// Get BloodDriveApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BloodDriveApi getBloodDriveApi() {
    return BloodDriveApi(dio, serializers);
  }

  /// Get BloodRequestApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BloodRequestApi getBloodRequestApi() {
    return BloodRequestApi(dio, serializers);
  }

  /// Get ContactApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ContactApi getContactApi() {
    return ContactApi(dio, serializers);
  }

  /// Get DonorProfileApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  DonorProfileApi getDonorProfileApi() {
    return DonorProfileApi(dio, serializers);
  }

  /// Get DonorRequestApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  DonorRequestApi getDonorRequestApi() {
    return DonorRequestApi(dio, serializers);
  }

  /// Get FacilityApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  FacilityApi getFacilityApi() {
    return FacilityApi(dio, serializers);
  }

  /// Get HelpApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  HelpApi getHelpApi() {
    return HelpApi(dio, serializers);
  }

  /// Get LocationSharingApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LocationSharingApi getLocationSharingApi() {
    return LocationSharingApi(dio, serializers);
  }

  /// Get NotificationApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  NotificationApi getNotificationApi() {
    return NotificationApi(dio, serializers);
  }

  /// Get NotificationChoicesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  NotificationChoicesApi getNotificationChoicesApi() {
    return NotificationChoicesApi(dio, serializers);
  }

  /// Get PasswordApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PasswordApi getPasswordApi() {
    return PasswordApi(dio, serializers);
  }

  /// Get PushTokenApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PushTokenApi getPushTokenApi() {
    return PushTokenApi(dio, serializers);
  }

  /// Get TermsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TermsApi getTermsApi() {
    return TermsApi(dio, serializers);
  }
}
