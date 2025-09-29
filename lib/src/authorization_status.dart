part of '../health.dart';

/// 授权请求状态（与 iOS HKAuthorizationRequestStatus 对齐）。
enum HealthAuthorizationRequestStatus {
  unknown,
  shouldRequest,
  unnecessary,
}

