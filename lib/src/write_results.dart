part of '../health.dart';

/// 通用写入结果结构。
///
/// - [success] 是否写入成功。
/// - [uuids] 本次写入涉及到的所有记录（包含类型与 uuid）。
class HealthWriteResult {
  final bool success;
  final List<HealthUUIDInfo> uuids;

  HealthWriteResult(this.success, this.uuids);
}

/// 单条写入记录标识。
///
/// - [type] 记录对应的 HealthDataType。
/// - [uuid] 平台返回的记录唯一标识，失败时可能为空字符串。
class HealthUUIDInfo {
  final HealthDataType type;
  final String uuid;

  HealthUUIDInfo(this.type, this.uuid);
}

