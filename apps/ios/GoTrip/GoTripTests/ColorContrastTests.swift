import Testing
import UIKit

@testable import GoTrip

/// ตรวจว่าคู่สีใน Design Token ผ่าน WCAG AA ทั้งโหมด light และ dark (PRD: Accessibility)
/// ข้อความปกติต้องได้อย่างน้อย 4.5:1 ส่วนเส้นขอบและไอคอนต้องได้อย่างน้อย 3:1 (WCAG 1.4.11)
struct ColorContrastTests {
    @Test(arguments: ContrastPair.all, Appearance.allCases)
    func pairMeetsWCAGAA(_ pair: ContrastPair, _ appearance: Appearance) {
        let ratio = Contrast.ratio(
            Contrast.resolved(pair.foreground, appearance.style),
            Contrast.resolved(pair.background, appearance.style)
        )
        #expect(ratio >= pair.minimum)
    }

    /// กันสูตรเพี้ยน: ดำบนขาวต้องได้ 21:1 และสีเดียวกันต้องได้ 1:1
    @Test func formulaMatchesWCAGReferenceValues() {
        #expect(abs(Contrast.ratio(.black, .white) - 21) < 0.001)
        #expect(abs(Contrast.ratio(.white, .white) - 1) < 0.001)
    }
}

enum Appearance: String, CaseIterable, Sendable, CustomStringConvertible,
    CustomTestStringConvertible {
    case light, dark

    var style: UIUserInterfaceStyle { self == .dark ? .dark : .light }
    var description: String { rawValue }
    var testDescription: String { rawValue }
}

struct ContrastPair: Sendable, CustomTestStringConvertible {
    let foreground: ColorResource
    let background: ColorResource
    let foregroundName: String
    let backgroundName: String
    let minimum: Double

    var testDescription: String { "\(foregroundName) บน \(backgroundName)" }

    static let text = 4.5
    static let nonText = 3.0

    /// คู่สีที่ใช้คู่กันจริงในแอป ถ้าดีไซน์เพิ่มหรือเปลี่ยนคู่ ให้แก้ที่นี่ที่เดียว
    /// ไม่ตรวจ textDisabled / surfaceDisabled (WCAG ยกเว้น component ที่ใช้งานไม่ได้) และ borderDefault (เส้นตกแต่ง)
    static let all: [ContrastPair] = [
        // ข้อความบนพื้นหลังหลัก
        .init(
            .textPrimary,
            "textPrimary",
            on: .backgroundPrimary,
            "backgroundPrimary",
            text
        ),
        .init(
            .textPrimary,
            "textPrimary",
            on: .surfaceCard,
            "surfaceCard",
            text
        ),
        .init(
            .textSecondary,
            "textSecondary",
            on: .backgroundPrimary,
            "backgroundPrimary",
            text
        ),
        .init(
            .textSecondary,
            "textSecondary",
            on: .surfaceCard,
            "surfaceCard",
            text
        ),
        .init(
            .textDestructive,
            "textDestructive",
            on: .backgroundPrimary,
            "backgroundPrimary",
            text
        ),
        .init(
            .textDestructive,
            "textDestructive",
            on: .surfaceCard,
            "surfaceCard",
            text
        ),
        .init(
            .textPrimary,
            "textPrimary",
            on: .surfaceControl,
            "surfaceControl",
            text
        ),
        .init(
            .textPrimary,
            "textPrimary",
            on: .segmentedThumb,
            "segmentedThumb",
            text
        ),
        .init(
            .brandPrimary,
            "brandPrimary",
            on: .surfaceCard,
            "surfaceCard",
            text
        ),
        .init(
            .brandPrimary,
            "brandPrimary",
            on: .surfaceControl,
            "surfaceControl",
            text
        ),

        // ข้อความบนปุ่มและพื้นสี
        .init(
            .textOnPrimary,
            "textOnPrimary",
            on: .brandPrimary,
            "brandPrimary",
            text
        ),
        .init(
            .textOnPrimary,
            "textOnPrimary",
            on: .brandPrimaryPressed,
            "brandPrimaryPressed",
            text
        ),
        .init(
            .textOnAccent,
            "textOnAccent",
            on: .accentOrange,
            "accentOrange",
            text
        ),
        .init(
            .textOnAccent,
            "textOnAccent",
            on: .accentYellow,
            "accentYellow",
            text
        ),
        .init(
            .textOnDestructive,
            "textOnDestructive",
            on: .statusDestructive,
            "statusDestructive",
            text
        ),
        .init(
            .textOnDestructive,
            "textOnDestructive",
            on: .statusDestructivePressed,
            "statusDestructivePressed",
            text
        ),
        .init(
            .textOnInverse,
            "textOnInverse",
            on: .surfaceInverse,
            "surfaceInverse",
            text
        ),
        .init(
            .textOnInverseSecondary,
            "textOnInverseSecondary",
            on: .surfaceInverse,
            "surfaceInverse",
            text
        ),
        .init(
            .textOnInverseAccent,
            "textOnInverseAccent",
            on: .surfaceInverse,
            "surfaceInverse",
            text
        ),

        // ป้ายสถานะ
        .init(
            .onStatusDestructiveSubtle,
            "onStatusDestructiveSubtle",
            on: .statusDestructiveSubtle,
            "statusDestructiveSubtle",
            text
        ),
        .init(
            .onStatusInfoSubtle,
            "onStatusInfoSubtle",
            on: .statusInfoSubtle,
            "statusInfoSubtle",
            text
        ),
        .init(
            .onStatusNeutralSubtle,
            "onStatusNeutralSubtle",
            on: .statusNeutralSubtle,
            "statusNeutralSubtle",
            text
        ),
        .init(
            .onStatusSuccessSubtle,
            "onStatusSuccessSubtle",
            on: .statusSuccessSubtle,
            "statusSuccessSubtle",
            text
        ),
        .init(
            .onStatusWarningSubtle,
            "onStatusWarningSubtle",
            on: .statusWarningSubtle,
            "statusWarningSubtle",
            text
        ),

        // ไม่ใช่ข้อความ: เส้นขอบช่องกรอก ไอคอน
        .init(
            .borderInput,
            "borderInput",
            on: .backgroundPrimary,
            "backgroundPrimary",
            nonText
        ),
        .init(
            .borderInput,
            "borderInput",
            on: .surfaceCard,
            "surfaceCard",
            nonText
        ),
        .init(
            .brandPrimary,
            "brandPrimary",
            on: .backgroundPrimary,
            "backgroundPrimary",
            nonText
        ),
        .init(
            .statusSuccess,
            "statusSuccess",
            on: .surfaceCard,
            "surfaceCard",
            nonText
        ),
        .init(
            .statusDestructive,
            "statusDestructive",
            on: .surfaceCard,
            "surfaceCard",
            nonText
        ),
    ]

    init(
        _ foreground: ColorResource,
        _ foregroundName: String,
        on background: ColorResource,
        _ backgroundName: String,
        _ minimum: Double
    ) {
        self.foreground = foreground
        self.foregroundName = foregroundName
        self.background = background
        self.backgroundName = backgroundName
        self.minimum = minimum
    }
}

/// สูตร contrast ratio ของ WCAG 2.x
enum Contrast {
    static func resolved(
        _ resource: ColorResource,
        _ style: UIUserInterfaceStyle
    ) -> UIColor {
        UIColor(resource: resource).resolvedColor(
            with: UITraitCollection(userInterfaceStyle: style)
        )
    }

    static func relativeLuminance(_ color: UIColor) -> Double {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        color.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        func linearize(_ channel: CGFloat) -> Double {
            let encoded = Double(channel)
            return encoded <= 0.04045
                ? encoded / 12.92 : pow((encoded + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linearize(red) + 0.7152 * linearize(green) + 0.0722
            * linearize(blue)
    }

    static func ratio(_ aColor: UIColor, _ bColor: UIColor) -> Double {
        let luminanceA = relativeLuminance(aColor)
        let luminanceB = relativeLuminance(bColor)
        return (max(luminanceA, luminanceB) + 0.05)
            / (min(luminanceA, luminanceB) + 0.05)
    }
}
