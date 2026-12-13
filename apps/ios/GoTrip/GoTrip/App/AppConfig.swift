import Foundation

/// ค่าตั้งของแอปที่ต่างกันตาม build configuration (Debug / Staging)
/// ค่าจริงอยู่ในไฟล์ Config/*.xcconfig แล้วส่งผ่าน Info.plist
enum AppConfig {
    /// URL ของ Backend เช่น http://localhost:8080
    static let apiBaseURL: URL = {
        guard
            let raw = Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as? String,
            let url = URL(string: raw)
        else {
            fatalError("ไม่พบ API_BASE_URL ใน Info.plist — เช็กไฟล์ xcconfig ของ build configuration นี้")
        }
        return url
    }()
}
