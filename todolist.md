# XYZEvent remaining release checks
- [ ] 宿主须添加 NSCalendarsFullAccessUsageDescription、NSRemindersFullAccessUsageDescription；若继续支持 iOS 16 及更早系统，保留旧的 NSCalendarsUsageDescription、NSRemindersUsageDescription。待测：允许/拒绝、读取/修改/删除提醒以及读写日历；仅用测试数据。
- [ ] Exercise a host CocoaPods integration and an SPM host archive.
- [ ] Review host privacy disclosures against actual permission/data paths.
- [ ] Run the manual hosted CI workflow; record the selected Xcode version and result.
- [ ] Review public API and versioning before tagging or merging to stable.
