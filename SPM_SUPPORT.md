# XYZEvent Swift Package Manager support / 支持说明
- iOS/iPadOS 18+, Swift 6 language mode; Swift tools 6.2 (Xcode with Swift 6.2 or later).
- In Xcode, add the repository URL, pick the `main` branch and link `XYZEvent`. Branch is a migration candidate, not a stable release.
- SwiftPM example / 清单示例:
  ```swift
  .package(url: "https://github.com/brandy2015/XYZEvent.git", branch: "main")
  // Target dependencies:
  .product(name: "XYZEvent", package: "XYZEvent")
  // Source:
  import XYZEvent
  ```
- No external SwiftPM dependency or package resource. Do not link the Pod and package in the same app. The original podspec is unchanged. Host apps keep ownership of permission strings and their privacy disclosures.
- Event stores and returned EventKit objects stay on MainActor. Permission callbacks pass only their result, and reminder fetch callbacks pass only identifiers. iOS 17+ uses full-access APIs.
- 事件库、提醒对象与回调在 MainActor 使用；授权回调只传结果，提醒检索只跨线程传标识符。iOS 17 起走 EventKit 完整权限；旧系统保留旧授权 API。
- 宿主须添加 NSCalendarsFullAccessUsageDescription、NSRemindersFullAccessUsageDescription；若继续支持 iOS 16 及更早系统，保留旧的 NSCalendarsUsageDescription、NSRemindersUsageDescription。待测：允许/拒绝、读取/修改/删除提醒以及读写日历；仅用测试数据。
- Verified on M6-2, Xcode 27.3 (27C47), Swift 6.4.4, iOS 27.3 SDK: Swift 6 consumer build for generic iOS Simulator at iOS 18.0 deployment target; Swift 5 source typecheck at iOS 13.0. This is not an iOS 18 runtime, physical device, full CocoaPods integration, or App Store archive test.
- CI: manual package build workflow supplied; no hosted CI result claimed.

## Distribution policy

Only SwiftPM on `main` is maintained. Prior CocoaPods releases and tags are unchanged; [pre-cutover source](https://github.com/brandy2015/XYZEvent/tree/3c22d16bada0c54d848688ee9f6ebd88109de385). No CocoaPods release is part of this cutover.
