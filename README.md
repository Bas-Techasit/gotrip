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

## Staging

รัน Backend จาก Docker image ที่ปล่อยแล้วบน GHCR ใช้ฐานข้อมูลแยกจาก dev

```bash
make staging VERSION=0.2.0   # เปิด staging แล้วรอจนพร้อม (เลขเวอร์ชันไม่มี v นำหน้า)
curl http://localhost:8081/api/v1/status
make staging-down            # ปิด staging ข้อมูลในฐานข้อมูลยังอยู่
```

- Backend อยู่ที่ http://localhost:8081 · Mailpit: http://localhost:8026 · เปิดพร้อมกับ dev ได้
- `curl` ต้องได้ `"environment":"staging"` และ `version` ตรงกับที่สั่ง
- ถ้าไม่ใส่ `VERSION` จะใช้ค่าเริ่มต้นใน `Makefile`
- ใช้ได้เฉพาะเวอร์ชันที่ปล่อยแล้ว ดูได้ที่ [Releases](https://github.com/Bas-Techasit/gotrip/releases)
- ถ้าดึง image แล้วขึ้น `denied` ให้เช็กว่าเวอร์ชันนั้นปล่อยแล้ว ถ้า package เป็น private ต้อง `docker login ghcr.io` ด้วย token ที่มีสิทธิ์ `read:packages` ก่อน
- แอป iOS: เลือก scheme **GoTrip Staging** ใน Xcode แล้วกด Run แอปจะต่อกับ port 8081

## ปล่อยเวอร์ชัน

ใช้เลขเวอร์ชันแบบ [SemVer](https://semver.org/) ปล่อยจาก `main` หลัง CI ผ่านแล้ว โดย push tag ที่ขึ้นต้นด้วย `v`

```bash
git switch main
git pull
git tag -a v0.2.0 -m "v0.2.0"
git push origin v0.2.0
```

จากนั้น [release.yml](.github/workflows/release.yml) จะทำต่อให้:

1. build และรัน test ของ Backend
2. push image ขึ้น `ghcr.io/bas-techasit/gotrip-api:0.2.0` (amd64 และ arm64)
3. สร้าง GitHub Release พร้อม release notes จาก PR ที่ merge แล้ว

ดูความคืบหน้าได้ในแท็บ Actions พอเสร็จแล้วให้ลองรันด้วย `make staging VERSION=0.2.0`

- **รุ่นทดลอง:** ใช้ tag ที่มี `-` เช่น `v0.2.0-rc.1` GitHub Release จะขึ้นเป็น pre-release
- **หลังปล่อย:** เปิด PR อัปเดตเลขเวอร์ชันเริ่มต้นใน `Makefile` และ `infra/compose.staging.yaml` เป็นรุ่นที่เพิ่งปล่อย และใน `backend/build.gradle.kts` เป็นรุ่นถัดไปที่ลงท้ายด้วย `-SNAPSHOT`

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

