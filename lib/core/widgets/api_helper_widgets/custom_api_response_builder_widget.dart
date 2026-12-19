import 'package:fintrack/core/network/api_response.dart';
import 'package:fintrack/core/network/api_status.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/widgets/custom_error_show_widget.dart';
import 'package:fintrack/core/widgets/custom_shimmer_loading_widget.dart';
import 'package:flutter/material.dart';

class CustomApiResponseBuilderWidget<T> extends StatelessWidget {
  final ApiResponse<T?> response;
  final Widget Function(T data) onSuccess;
  final Widget? loading;
  final Widget? apiError;
  final Widget? networkError;
  final VoidCallback? onRetry;
  final int? count;
  final Future<void> Function()? onRefresh;

  const CustomApiResponseBuilderWidget({
    super.key,
    required this.response,
    required this.onSuccess,
    required this.onRetry,
    this.loading,
    this.apiError,
    this.networkError,
    this.count,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    switch (response.status) {
      case ApiStatus.initial:
      case ApiStatus.loading:
        return onRefresh != null
            ? RefreshIndicator(
                backgroundColor: context.cardColor,
                color: context.iconcolor,
                onRefresh: onRefresh!,
                child:
                    loading ?? CustomShimmerLoadingWidget(count: count ?? 10),
              )
            : loading ?? CustomShimmerLoadingWidget(count: count ?? 10);
      case ApiStatus.error:
        return apiError ??
            CustomErrorShowWidget(
              errorMessage: response.message ?? "Something went wrong",
              onRetry: onRetry,
              isNetworkError: false,
            );
      case ApiStatus.networkError:
        return networkError ??
            CustomErrorShowWidget(
              errorMessage:
                  response.message ??
                  "No Internet Connection.\nPlease check your network.",
              onRetry: onRetry,
              isNetworkError: true,
            );
      case ApiStatus.success:
        final data = response.data;
        if (data == null) {
          return apiError ??
              CustomErrorShowWidget(
                errorMessage: "No data returned",
                onRetry: onRetry,
                isNetworkError: false,
              );
        }
        return onRefresh != null
            ? RefreshIndicator(
                backgroundColor: context.cardColor,
                color: context.iconcolor,
                onRefresh: onRefresh!,
                child: onSuccess(data as T),
              )
            : onSuccess(data as T);
    }
  }
}
