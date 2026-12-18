# XYZEvent migration notes
- Branch: spm-ios18; product/target: XYZEvent; no package resources or third-party package dependencies.
- 事件库、提醒对象与回调在 MainActor 使用；授权回调只传结果，提醒检索只跨线程传标识符。iOS 17 起走 EventKit 完整权限；旧系统保留旧授权 API。
- Validation host: M6-2 / Xcode 27.3 / Swift 6.4.4; evidence and limits: [SPM_SUPPORT.md](SPM_SUPPORT.md).
- No podspec or stable-release changes. Before tagging, close the applicable runtime and host integration checks in [todolist.md](todolist.md).
