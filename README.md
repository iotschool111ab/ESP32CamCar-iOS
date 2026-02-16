# ESP32-CAM 遙控影像車 iOS App

SwiftUI 原生 iOS App，用於控制 ESP32-CAM 遙控影像車。

## 功能
- AP / WIFI 雙模式連線
- 即時影像串流 (低/高解析度切換)
- 方向控制 (按住移動、放開停止)
- 馬達速度調整 (50-255)
- 伺服馬達角度控制 (300-700)
- LED 燈光開關及亮度調整

## 建立專案步驟

1. 開啟 Xcode → File → New → Project → iOS → App
2. Product Name: `ESP32CamCar`
3. Interface: **SwiftUI**，Language: **Swift**
4. 建立完成後，將本資料夾中 `ESP32CamCar/` 下的所有 `.swift` 檔案取代或加入 Xcode 專案中：
   - 刪除 Xcode 自動產生的 `ContentView.swift`
   - 將 `ESP32CamCarApp.swift` 取代自動產生的版本
   - 加入 `Models/`、`Services/`、`Views/` 資料夾下的所有檔案
5. 將 `Info.plist` 的 ATS 設定加入專案：
   - 在 Xcode 專案設定 → Info → Custom iOS Target Properties
   - 新增 `App Transport Security Settings` → `Allow Arbitrary Loads` = `YES`
6. Build Target: iOS 17.0 以上

## 使用方式

### AP 模式
1. 開啟 ESP32-CAM 電源
2. iPhone 連接 `winmarkAP` WiFi 熱點
3. App 中選擇 AP 模式，點擊「連線」

### WIFI 模式
1. ESP32-CAM 與 iPhone 連接同一 WiFi
2. 查詢 ESP32-CAM 取得的 IP 位址
3. App 中選擇 WIFI 模式，輸入 IP，點擊「連線」

## 系統需求
- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+
