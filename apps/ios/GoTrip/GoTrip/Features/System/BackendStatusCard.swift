import SwiftUI

/// การ์ดแสดงสถานะ Backend สำหรับช่วงพัฒนา (M0) — ย้ายไปเมนู dev ภายหลัง
/// รับข้อมูลเข้ามาอย่างเดียว ไม่รู้ว่าข้อมูลมาจากไหน (ใช้ซ้ำและ Preview ได้ง่าย)
struct BackendStatusCard: View {
    let status: BackendStatus
    let baseURL: String
    let onRetry: () async -> Void

    var body: some View {
        HStack(spacing: 12) {
            indicator
            VStack(alignment: .leading, spacing: 2) {
                Text("Backend")
                    .font(.subheadline.weight(.semibold))
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            Button("ลองใหม่") {
                Task { await onRetry() }
            }
            .buttonStyle(.bordered)
            .disabled(status == .checking)
        }
        .padding(16)
        .background(.background.secondary, in: .rect(cornerRadius: 20))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("สถานะ Backend: \(message)")
    }

    @ViewBuilder
    private var indicator: some View {
        switch status {
        case .checking:
            ProgressView()
        case .up:
            // สีระบบไปก่อน — จะเปลี่ยนเป็น token "success" ใน issue Design Token
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)
                .font(.title2)
        case .down, .unreachable:
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(.red)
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
    VStack(spacing: 12) {
        BackendStatusCard(status: .checking, baseURL: "http://localhost:8080") {}
        BackendStatusCard(status: .up, baseURL: "http://localhost:8080") {}
        BackendStatusCard(status: .down(status: "DOWN"), baseURL: "http://localhost:8080") {}
        BackendStatusCard(status: .unreachable, baseURL: "http://localhost:8080") {}
    }
    .padding()
}
