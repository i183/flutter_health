# Repository Guidelines

本仓库是一个 Flutter 插件，提供统一的 Dart API 以访问 iOS 的 HealthKit 与 Android 的 Health Connect。

## 项目结构与模块组织
- `lib/`：对外 API（`health.dart`、生成的 `*.g.dart`）；内部实现在 `lib/src/`（平台通道、模型、类型）。
- `android/`、`ios/`：原生插件实现（`HealthPlugin`）及清单/配置。
- `test/`：单元测试与 mocks（如 `test/health_test.dart`、`test/mocks/`）。
- `example/`：示例应用，便于本地手动验证（如存在）。

约定：仅从 `lib/health.dart` 暴露公共接口；文件名使用 `snake_case.dart`。

## 构建、测试与开发命令
- `flutter pub get`：安装依赖。
- `dart run build_runner build --delete-conflicting-outputs`：生成序列化代码（`*.g.dart`）。
- `dart format .`：格式化代码。
- `dart analyze`：静态检查（规则见 `analysis_options.yaml`）。
- `flutter test` / `flutter test --coverage`：运行测试/输出覆盖率到 `coverage/lcov.info`。
- `flutter run`：在连接设备上运行示例（于 `example/` 目录执行）。

## 编码风格与命名规范
- Dart 两空格缩进，尽量使用尾随逗号以稳定 diff。
- 文件名 snake_case；类名 PascalCase；成员/方法 camelCase；优先单引号。
- 导入顺序：SDK、第三方、相对路径；提交前修复全部 `dart analyze` 警告。

## 测试指南
- 使用 `flutter_test`，可配合 `mocktail`/`mockito`。
- 测试文件命名 `*_test.dart`，按功能分组。
- 运行单文件示例：`flutter test test/health_test.dart -r expanded`。

## 提交与合并请求规范
- 建议使用 Conventional Commits（如 `feat:`、`fix:`、`docs:`）。
- 发版需更新 `CHANGELOG.md` 并同步 `pubspec.yaml` 的 `version`。
- PR 需包含：变更说明、关联 issue、平台影响（iOS/Android）、必要截图/日志；确保分析、测试与代码生成均通过。

## 平台与安全提示
- iOS：在 `ios/Runner/Info.plist` 添加 `NSHealthUpdateUsageDescription` 与 `NSHealthShareUsageDescription`，并配置 HealthKit entitlements。
- Android：在 `android/src/main/AndroidManifest.xml` 申请 Health Connect 权限，并在包含 Health Connect 的设备/模拟器上验证。

## 代理特别说明
- 在本仓库目录范围内，后续所有问题与回复必须使用中文。
