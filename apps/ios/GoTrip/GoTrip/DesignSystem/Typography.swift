//
//  Typography.swift
//  GoTrip
//
//  Created by Techasit Chinsomrong on 20/12/2569 BE.
//

/**
 Token                      สร้างจาก    ขนาดในดีไซน์ที่รวมเข้ามา    ใช้กับ
 displayTitle            .largeTitle.bold()    44, 30    ตัวเลขใหญ่ หน้า Splash
 screenTitle             .title.bold()    28    หัวหน้าจอ (มีใน 87 หน้า)
 sectionTitle            .title2.bold()    24, 22    หัวชีต หัวส่วนใหญ่
 groupTitle               .title3.bold()    20    หัวกลุ่มในหน้า
 buttonLabel            .headline    17    ปุ่มหลัก ชื่อรายการเด่น
 itemTitle                  .callout.weight(.semibold)    16 (600/700)    ชื่อในการ์ด ชื่อสถานที่
 bodyText                 .callout    16 (400/500)    เนื้อความ ข้อความในช่องกรอก
 detailText                .subheadline    15, 14    คำอธิบาย ข้อความรอง
 metaText                  .footnote    13    เวลา ข้อความใต้ช่องกรอก
 captionText             .caption    12, 11, 10    ป้ายเล็ก จำนวน หน่วย
 */

import SwiftUI

extension Font {
    static let displayTitle: Font = .largeTitle.bold()
    static let screenTitle: Font = .title.bold()
    static let sectionTitle: Font = .title2.bold()
    static let groupTitle: Font = .title3.bold()
    static let buttonLabel: Font = .headline
    static let itemTitle: Font = .callout.weight(.semibold)
    static let bodyText: Font = .callout
    static let detailText: Font = .subheadline
    static let metaText: Font = .footnote
    static let captionText: Font = .caption
}

#if DEBUG

/// หน้าตรวจ typography token: แสดงทุก token ด้วยข้อความไทยที่มีสระบนและวรรณยุกต์ซ้อน
/// พื้นสีจางหลังข้อความคือกรอบบรรทัด ถ้าสระบนหรือวรรณยุกต์ล้นออกนอกกรอบ หรือชนบรรทัดบน
/// ให้เติม `.lineSpacing(...)` เฉพาะ token นั้น
struct TypographySpecimen: View {
    static let sample = "ที่พักเชียงใหม่ ปี่ใหญ่ ฉี่ ญี่ปุ่น"

    static let tokens: [(name: String, font: Font)] = [
        ("displayTitle", .displayTitle),
        ("screenTitle", .screenTitle),
        ("sectionTitle", .sectionTitle),
        ("groupTitle", .groupTitle),
        ("buttonLabel", .buttonLabel),
        ("itemTitle", .itemTitle),
        ("bodyText", .bodyText),
        ("detailText", .detailText),
        ("metaText", .metaText),
        ("captionText", .captionText),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            ForEach(Self.tokens, id: \.name) { token in
                VStack(alignment: .leading, spacing: 4) {
                    Text(token.name)
                        .font(.caption.monospaced())
                        .foregroundStyle(.textSecondary)
                    // ข้อความซ้ำสามรอบให้ทุก token ขึ้นหลายบรรทัด จะได้เห็นว่าวรรณยุกต์ชนบรรทัดบนไหม
                    Text([Self.sample, Self.sample, Self.sample].joined(separator: " "))
                        .font(token.font)
                        .foregroundStyle(.textPrimary)
                        .background(.brandPrimary.opacity(0.12))
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.backgroundPrimary)
    }
}

#Preview("ขนาดปกติ") {
    ScrollView { TypographySpecimen() }
        .background(.backgroundPrimary)
}

#Preview("Accessibility 3") {
    ScrollView { TypographySpecimen() }
        .background(.backgroundPrimary)
        .dynamicTypeSize(.accessibility3)
}

#Preview("Dark Mode") {
    ScrollView { TypographySpecimen() }
        .background(.backgroundPrimary)
        .preferredColorScheme(.dark)
}

#endif
