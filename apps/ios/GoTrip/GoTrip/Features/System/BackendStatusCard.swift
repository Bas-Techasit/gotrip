import SwiftUI

/// การ์ดแสดงสถานะ Backend สำหรับช่วงพัฒนา (M0) — ย้ายไปเมนู dev ภายหลัง
/// รับข้อมูลเข้ามาอย่างเดียว ไม่รู้ว่าข้อมูลมาจากไหน (ใช้ซ้ำและ Preview ได้ง่าย)
struct BackendStatusCard: View {
    let status: BackendStatus
    let baseURL: String
    let onRetry: () async -> Void

    var body: some View {
        HStack(spacing: Spacing.md) {
            indicator
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                Text("Backend")
                    .font(.itemTitle)
                    .foregroundStyle(.textPrimary)
                Text(message)
                    .font(.metaText)
                    .foregroundStyle(.textSecondary)
            }
            Spacer(minLength: 0)
            Button("ลองใหม่") {
                Task { await onRetry() }
            }
            .buttonStyle(.bordered)
            .tint(.brandPrimary)
            .disabled(status == .checking)
        }
        .padding(Spacing.lg)
        .background(.surfaceCard, in: .rect(cornerRadius: Radius.lg))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("สถานะ Backend: \(message)")
    }

    @ViewBuilder
    private var indicator: some View {
        switch status {
        case .checking:
            ProgressView()
        case .up:
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.statusSuccess)
                .font(.title2)
        case .down, .unreachable:
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(.statusDestructive)
                .font(.title2)
        }
    }

    private var message: String {
        switch status {
        case .checking: "กำลังเช็ก…"
        case .up: "UP · \(baseURL)"
        case .down(let value): "ตอบกลับแต่ไม่พร้อม (\(value))"
        case .unreachable: "เชื่อมต่อไม่ได้ · รัน make dev แล้วกดลองใหม่"
        }
    }
}

#Preview("ทุกสถานะ") {
    VStack(spacing: Spacing.md) {
        BackendStatusCard(status: .checking, baseURL: "http://localhost:8080") {}
        BackendStatusCard(status: .up, baseURL: "http://localhost:8080") {}
        BackendStatusCard(status: .down(status: "DOWN"), baseURL: "http://localhost:8080") {}
        BackendStatusCard(status: .unreachable, baseURL: "http://localhost:8080") {}
    }
    .padding()
    .background(.backgroundPrimary)
}
