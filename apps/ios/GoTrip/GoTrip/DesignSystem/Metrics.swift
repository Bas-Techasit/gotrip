//
//  Metrics.swift
//  GoTrip
//
//  Created by Techasit Chinsomrong on 20/12/2569 BE.
//

import SwiftUI

enum Spacing {
    static let xxs: CGFloat = 2
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
}

enum Radius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 14
    static let lg: CGFloat = 18
    static let xl: CGFloat = 22
    static let xxl: CGFloat = 28
}

// มุมโค้ง: ใช้ `.rect(cornerRadius: Radius.xx)` หรือ `RoundedRectangle(cornerRadius:)` ตรง ๆ
// ค่าเริ่มต้นของทั้งสองเป็น `.continuous` อยู่แล้ว ส่วนปุ่มหรือป้ายทรงแคปซูลใช้ `Capsule()`
// ไม่ทำ extension `cornerRadius(_:)` เพราะชื่อชนกับของ SwiftUI ทำให้เรียกแล้ว compile ไม่ผ่าน (ambiguous)

enum Size {
    static let touchMin: CGFloat = 44
    static let avatarSmall: CGFloat = 28
    static let avatarLarge: CGFloat = 48
    static let statusDot: CGFloat = 6
    static let borderThin: CGFloat = 1
    static let borderThick: CGFloat = 2
}

#if DEBUG

/// หน้าตรวจ metric token: แสดงทุกค่าของ Spacing, Radius และ Size
struct MetricsSpecimen: View {
    static let spacing: [(name: String, value: CGFloat)] = [
        ("xxs", Spacing.xxs), ("xs", Spacing.xs), ("sm", Spacing.sm), ("md", Spacing.md),
        ("lg", Spacing.lg), ("xl", Spacing.xl), ("xxl", Spacing.xxl),
    ]
    static let radius: [(name: String, value: CGFloat)] = [
        ("sm", Radius.sm), ("md", Radius.md), ("lg", Radius.lg), ("xl", Radius.xl), ("xxl", Radius.xxl),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xl) {
            section("Spacing") {
                ForEach(Self.spacing, id: \.name) { item in
                    row("\(item.name) · \(Int(item.value))") {
                        Rectangle()
                            .fill(.brandPrimary)
                            .frame(width: item.value, height: Spacing.lg)
                    }
                }
            }

            section("Radius") {
                ForEach(Self.radius, id: \.name) { item in
                    row("\(item.name) · \(Int(item.value))") {
                        RoundedRectangle(cornerRadius: item.value)
                            .fill(.surfaceCard)
                            .stroke(.borderInput, lineWidth: Size.borderThin)
                            .frame(width: 120, height: 64)
                    }
                }
                row("Capsule") {
                    Capsule()
                        .fill(.surfaceCard)
                        .stroke(.borderInput, lineWidth: Size.borderThin)
                        .frame(width: 120, height: Size.touchMin)
                }
            }

            section("Size") {
                row("touchMin · \(Int(Size.touchMin))") {
                    Rectangle()
                        .fill(.brandPrimary.opacity(0.2))
                        .frame(width: Size.touchMin, height: Size.touchMin)
                }
                row("avatarSmall · \(Int(Size.avatarSmall))") {
                    Circle().fill(.brandPrimary).frame(width: Size.avatarSmall, height: Size.avatarSmall)
                }
                row("avatarLarge · \(Int(Size.avatarLarge))") {
                    Circle().fill(.brandPrimary).frame(width: Size.avatarLarge, height: Size.avatarLarge)
                }
                row("statusDot · \(Int(Size.statusDot))") {
                    Circle().fill(.statusSuccess).frame(width: Size.statusDot, height: Size.statusDot)
                }
                row("borderThin · \(Int(Size.borderThin))") {
                    Rectangle().fill(.borderInput).frame(width: 120, height: Size.borderThin)
                }
                row("borderThick · \(Int(Size.borderThick))") {
                    Rectangle().fill(.borderInput).frame(width: 120, height: Size.borderThick)
                }
            }
        }
        .padding(Spacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.backgroundPrimary)
    }

    private func section(_ title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text(title)
                .font(.groupTitle)
                .foregroundStyle(.textPrimary)
            content()
        }
    }

    private func row(_ label: String, @ViewBuilder sample: () -> some View) -> some View {
        HStack(spacing: Spacing.md) {
            Text(label)
                .font(.metaText.monospaced())
                .foregroundStyle(.textSecondary)
                .frame(width: 140, alignment: .leading)
            sample()
        }
    }
}

#Preview("Light") {
    ScrollView { MetricsSpecimen() }
        .background(.backgroundPrimary)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    ScrollView { MetricsSpecimen() }
        .background(.backgroundPrimary)
        .preferredColorScheme(.dark)
}

#endif
