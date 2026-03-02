import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SosmedLoginHelper {
  SosmedLoginHelper._();

  static const int google = 1;
  static const int facebook = 2;
  static const int apple = 3;

  static String getProviderName(int providerId) {
    switch (providerId) {
      case google:
        return 'Google';
      case facebook:
        return 'Facebook';
      case apple:
        return 'Apple';
      default:
        return '-';
    }
  }

  /// login base on providerId
  static Future<Either<String, String>> login({required int providerId}) async {
    switch (providerId) {
      case google:
        return googleLogin();
      case facebook:
        return facebookLogin();
      default:
        return googleLogin();
    }
  }

  /// logout base on providerId
  static Future<void> logout({required int providerId}) async {
    switch (providerId) {
      case google:
        return googleLogout();
      case facebook:
        return facebookLogout();
      default:
        return googleLogout();
    }
  }

  /// Sosmed only signed out when access token is null
  static Future<Either<String, String>> googleLogin() async {
    try {
      final GoogleSignInAccount? googleUser =
          await GoogleSignIn(scopes: ['email']).signIn();

      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      final accessToken = googleAuth?.idToken;

      if (accessToken == null) {
        GoogleSignIn().signOut();
        return Left("auth.sosMed.canceled".tr);
      }

      return Right(accessToken);
    } catch (err) {
      return Left(err.toString());
    }
  }

  static Future<void> googleLogout() => GoogleSignIn().signOut();

  /// Sosmed only signed out when access token is null
  static Future<Either<String, String>> facebookLogin() async {
    try {
      final LoginResult loginResult = await FacebookAuth.instance.login();
      final accessToken = loginResult.accessToken?.token;
      final userData = await FacebookAuth.instance.getUserData();
      final email = userData['email'];

      if (loginResult.status == LoginStatus.failed) {
        return Left("auth.sosMed.canceled".tr);
      }

      if (accessToken == null || email == null) {
        FacebookAuth.instance.logOut();
        return Left("auth.sosMed.canceled".tr);
      }

      return Right(accessToken);
    } catch (err) {
      return Left(err.toString());
    }

    // return const Left('Facebook login is disabled');
    // try {
    //   final LoginResult loginResult = await FacebookAuth.instance.login();
    //   final accessToken = loginResult.accessToken?.token;
    //   final userData = await FacebookAuth.instance.getUserData();
    //   final email = userData['email'];
    //
    //   if (accessToken == null || email == null) {
    //     FacebookAuth.instance.logOut();
    //     return Left("auth.sosMed.canceled".tr);
    //   }
    //
    //   return Right(accessToken);
    // } catch (err) {
    //   return Left(err.toString());
    // }
  }

  /// Sosmed only signed out when access token is null
  // static Future<Either<String, String>> appleLogin() async {
  //   try {
  //     final rawNonce = generateNonce();
  //     final nonce = sha256ofString(rawNonce);
  //
  //     // Request credential for the currently signed in Apple account.
  //     final appleCredential = await SignInWithApple.getAppleIDCredential(
  //       scopes: [AppleIDAuthorizationScopes.email],
  //       nonce: nonce,
  //     );
  //
  //     // Create an `OAuthCredential` from the credential returned by Apple.
  //     final accessToken = appleCredential.identityToken;
  //
  //     if (accessToken == null) {
  //       FacebookAuth.instance.logOut();
  //       return Left("auth.sosMed.canceled".tr);
  //     }
  //
  //     return Right(accessToken);
  //   } catch (err) {
  //     return Left(err.toString());
  //   }
  // }

  static Future<void> facebookLogout() async {
    // return FacebookAuth.instance.logOut();
    return;
  }

  static Future<void> logoutAll() async {
    await Future.wait([
      googleLogout(),
      facebookLogout(),
    ]);
  }

  /// Generates a cryptographically secure random nonce, to be included in a
  /// credential request.
  static String generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }

  /// Returns the sha256 hash of [input] in hex notation.
  static String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}
