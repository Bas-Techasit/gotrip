# GoTrip
![CI](https://github.com/Bas-Techasit/gotrip/actions/workflows/ci.yml/badge.svg)

แอปวางแผนทริปกับเพื่อนสำหรับ iOS (โปรเจคจบ) — Frontend: SwiftUI · Backend: Java Spring Boot · Database: PostgreSQL

> สถานะ: M0 — กำลังตั้งโปรเจค

## โครงสร้าง repo

| โฟลเดอร์ | เนื้อหา |
| --- | --- |
| `apps/ios/` | แอป iOS (SwiftUI, iOS 27) |
| `backend/` | API (Spring Boot, Java 25, Gradle) |
| `api/` | สัญญา API (`openapi.yaml`) ใช้ร่วมกันทั้งสองฝั่ง |
| `infra/` | Docker Compose สำหรับ dev และ staging |
| `docs/` | PRD, ADR, สคริปต์เดโม |
| `.github/` | CI/CD workflows, PR และ issue templates |

## สิ่งที่ต้องติดตั้ง

- Xcode 27.2 (iOS 27 Simulator)
- JDK 25
- Docker Desktop หรือ OrbStack
- GitHub CLI (`gh`)
- SwiftLint (`brew install swiftlint`) ใช้เวอร์ชันเดียวกับ CI (ดู `SWIFTLINT_VERSION` ใน `.github/workflows/ci.yml`)

## เริ่มใช้งาน

```bash
make up      # เปิด Postgres + Mailpit
make dev     # รัน Backend ที่ http://localhost:8080
make test    # รัน test
```

พิมพ์ `make` เพื่อดูคำสั่งทั้งหมด · Mailpit: http://localhost:8025

## เอกสาร

- [PRD](docs/PRD.md)
- [Architecture Decision Records](docs/adr/)
- [Color tokens](docs/design/color-tokens.md)

## วิธีทำงานใน repo นี้

- ทุกการเปลี่ยนแปลงผ่าน Pull Request และ CI ต้องผ่านก่อน merge
- ชื่อ branch: `feat/<issue>-<slug>`, `fix/…`, `chore/…`, `docs/…`
- Commit ตาม [Conventional Commits](https://www.conventionalcommits.org/)
- ก่อน push ให้รัน `make format-code` เพื่อจัด format code ของ iOS และ Backend แล้วรัน `make lint-code` เพื่อหาจุดที่ต้องแก้เอง
- เทสต์ iOS: unit test ใช้ Swift Testing (`@Test`, `#expect`) · UI test และ performance test ใช้ XCTest

