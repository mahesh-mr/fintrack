import 'dart:developer';

import 'package:fintrack/core/network/api_response.dart';
import 'package:fintrack/core/network/api_status.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';

/// ✅ NEW: Extension for cleaner error handling in Views (MVVM pattern)
extension ApiResponseExtension<T> on ApiResponse<T> {
  /// Handles API response and shows appropriate UI feedback
  /// Returns true if successful, false otherwise
  bool handleResponse(
    BuildContext context, {
    VoidCallback? onSuccess,
    VoidCallback? onError,
    VoidCallback? onNetworkError,
    String? successMessage,
    String? errorMessage,
    String? networkErrorMessage,
  }) {
    log("status: $status");
    switch (status) {
      case ApiStatus.success:
        if (successMessage != null) {
          log("successMessage: $successMessage");
          UiUtils.showSnackBarMessage(context, successMessage, isSuccess: true);
        }
        onSuccess?.call();
        return true;

      case ApiStatus.error:
        UiUtils.showSnackBarMessage(
          context,
          errorMessage ?? message ?? "Something went wrong",
          isSuccess: false,
        );
        onError?.call();
        return false;

      case ApiStatus.networkError:
        UiUtils.showSnackBarMessage(
          context,
          networkErrorMessage ??
              message ??
              "No Internet Connection. Please check your network.",
          isSuccess: false,
        );
        onNetworkError?.call();
        return false;

      default:
        return false;
    }
  }
}
