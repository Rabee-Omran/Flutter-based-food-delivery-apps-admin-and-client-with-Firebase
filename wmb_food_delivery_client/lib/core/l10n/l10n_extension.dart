import 'package:flutter/material.dart';
import 'package:wmb_food_delivery/core/l10n/arb/app_localizations.dart';

extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  String translateError(String? errorKey) {
    if (errorKey == null || errorKey.isEmpty) return l10n.authenticationFailed;

    switch (errorKey) {
      case 'noInternetError':
        return l10n.noInternetError;
      case 'userNotFound':
        return l10n.userNotFound;
      case 'userNotAuthenticated':
        return l10n.userNotAuthenticated;
      case 'usernameNotFound':
        return l10n.usernameNotFound;
      case 'wrongPassword':
        return l10n.wrongPassword;
      case 'emailAlreadyInUse':
        return l10n.emailAlreadyInUse;
      case 'invalidEmail':
        return l10n.invalidEmail;
      case 'usernameAlreadyInUse':
        return l10n.usernameAlreadyInUse;
      case 'weakPassword':
        return l10n.weakPassword;
      case 'userDisabled':
        return l10n.userDisabled;
      case 'tooManyRequests':
        return l10n.tooManyRequests;
      case 'operationNotAllowed':
        return l10n.operationNotAllowed;
      case 'userNotFoundError':
        return l10n.userNotFoundError;
      case 'failedToCreateUser':
        return l10n.failedToCreateUser;
      case 'authenticationFailed':
        return l10n.authenticationFailed;
      case 'serverError':
        return l10n.serverError;
      case 'connectionError':
        return l10n.connectionError;
      case 'genericError':
        return l10n.genericError;
      default:
        // If it's not a key, it might be a direct message from server/exception
        return errorKey.contains('FirebaseException') ||
                errorKey.contains('Exception')
            ? l10n.authenticationFailed
            : errorKey;
    }
  }
}
