# 0005. เก็บสีของแอปใน Asset Catalog เฉพาะชั้น semantic

- **สถานะ:** Accepted
- **วันที่:** 2026-12-19

## บริบท

ดีไซน์ในหน้า UI สี และ Figma Variables แบ่งสีเป็น 2 ชั้น
- **primitive** — ค่าดิบ 71 สี (7 ตระกูล × 10 ระดับ + white) เช่น `blue/700`
- **semantic** — สีตามหน้าที่ เช่น `textPrimary`, `surfaceCard` แต่ละตัวชี้ไปที่ primitive

แอปต้องรองรับ Light และ Dark Mode และต้องผ่าน contrast ตาม WCAG AA
ทุกหน้าต้องเรียกสีตามหน้าที่ ไม่ใช่ค่า hex เพื่อให้แก้สีที่เดียวแล้วเปลี่ยนทั้งแอป

แผนแรกเขียนสีเป็นโค้ด Swift ล้วน แต่ก่อนเริ่มเขียนได้เปลี่ยนเป็น Asset Catalog ตาม ADR นี้

## ตัวเลือกที่พิจารณา

1. **Swift ล้วน** — `Primitives.swift` เก็บค่าดิบ ส่วน semantic สร้างด้วย `UIColor(dynamicProvider:)` และเขียน extension `ShapeStyle` เอง
   - ข้อดี: semantic อ้างถึง primitive ได้จริง, รีวิวใน diff ได้ทุกบรรทัด
   - ข้อเสีย: ต้องเขียนและดูแลโค้ดเองทั้งหมด, ดูสีใน Xcode ไม่ได้, ทุกจุดที่ต้องใช้ `UIColor` ต้องแปลงเอง
2. **Asset Catalog เฉพาะ semantic** — 1 Color Set ต่อ 1 token มีค่า Any (Light) และ Dark
   - ข้อดี: Light/Dark ในตัว, ดูสีได้ใน Xcode, Xcode สร้าง symbol ให้ (`.textPrimary`) และพิมพ์ชื่อผิดจะ compile ไม่ผ่าน, เพิ่ม High Contrast ทีหลังได้โดยไม่แก้โค้ด
   - ข้อเสีย: Color Set อ้างถึง Color Set อื่นไม่ได้ ต้องใส่ hex ตรงๆ, ไฟล์ `Contents.json` อ่านใน diff ยาก
3. **Asset Catalog ทั้ง 2 ชั้น** — ใส่ primitive 71 ตัวลงไปด้วย
   - ข้อดี: มีครบทุกสีใน Xcode
   - ข้อเสีย: ยังอ้างถึงกันไม่ได้อยู่ดี และ Xcode จะสร้าง `.blue700` ให้ทุกหน้าเรียกได้ ขัดกับกฎ "หน้าจอห้ามเรียก primitive"

## การตัดสินใจ

ใช้ **ตัวเลือก 2: Asset Catalog เฉพาะชั้น semantic**

| เรื่อง | กติกา |
| --- | --- |
| ที่เก็บ | `DesignSystem/Colors.xcassets` แยกจาก `Assets.xcassets` แบ่งโฟลเดอร์ Brand, Accent, Text, Surface, Border, Status, Segmented โดยไม่เปิด Provides Namespace |
| Color Set | ชื่อ camelCase ตรงกับ token · Appearances: Any, Dark · Content: sRGB |
| การเรียกใช้ | ใช้ symbol ที่ Xcode สร้าง เช่น `.foregroundStyle(.textPrimary)` หรือ `Color(.textPrimary)` (Build Settings: Generate Swift Asset Symbol Extensions = Yes) |
| primitive | ไม่อยู่ใน catalog · การชี้จาก semantic ไป primitive บันทึกใน [docs/design/color-tokens.md](../design/color-tokens.md) |
| ห้าม | ค่า hex, `Color(red:…)` หรือ `UIColor(red:…)` ในโฟลเดอร์ `Features/` |
| AccentColor | ตั้งให้ตรงกับ `brandPrimary` เพื่อให้ control ของระบบเป็นสีแบรนด์ |
| ส่วนที่ระบบวาด | ใช้สีของระบบ ไม่สร้าง token · ได้แก่ ขีดจับของชีต (`.presentationDragIndicator(.visible)`), คีย์บอร์ด, แผนที่ MapKit, หน้าจอครอปรูป |
| สีใหม่ | เพิ่ม Color Set + แถวใน `color-tokens.md` + เทสต์ contrast ถ้าเป็นคู่ตัวอักษร ใน PR เดียวกัน |

ค่าเริ่มต้นมี 38 token ปรับจาก Figma (Semantic Light) ดังนี้
- **ค่า Dark ทั้งหมด** ออกแบบใหม่ เพราะ Figma มีแต่ Light
- `textDisabled` (Light) เปลี่ยนจาก gray/600 เป็น gray/400 เพราะเดิมซ้ำกับ `textSecondary` จนแยกไม่ออกว่าอะไรกดได้
- เพิ่ม `textOnAccent`, `textOnInverse`, `textOnInverseSecondary`, `textOnInverseAccent`, `surfaceInverse`, `borderInput` และคู่ subtle ของ destructive กับ warning ที่หน้า UI สี ใช้แต่ Figma ยังไม่มี
- `#E4E6EB` (พื้นปุ่มที่กดไม่ได้ในหน้า Login ถูกพัก และ VerifyEmail รหัสผิด) รวมเข้ากับ `surfaceDisabled` เพราะเป็นหน้าที่เดียวกันและสีใกล้กัน
- `#C7C7D1` ในดีไซน์ใช้ 2 ที่: ขีดจับของชีต ให้ระบบวาด (ตามตารางด้านบน), ตัวอักษรรองในข้อความเด้ง เป็น `textOnInverseSecondary` (gray/200 · gray/600)

## ผลที่ตามมา

**ข้อดี**
- ไม่มีโค้ดสีให้ดูแล หน้าจอสลับ Light/Dark เองตามระบบ
- ชื่อ token ผิดจะเจอตอน build ไม่ใช่ตอนรัน
- Preview ทุกหน้าดูได้ทั้ง 2 โหมดด้วย `.preferredColorScheme(.dark)`

**ข้อเสียและความเสี่ยง**
- hex ใน Color Set อาจไม่ตรงกับ `color-tokens.md` ถ้าแก้ที่เดียว — ตรวจใน self-review ทุก PR ที่แตะสี
- เปลี่ยน primitive 1 ตัวต้องไล่แก้ทุก Color Set ที่ใช้ค่านั้นเอง
- เทสต์ contrast ต้องดึงสีแต่ละโหมดด้วย `UIColor(resource:).resolvedColor(with:)` แทนการอ่านค่าจากโค้ดตรงๆ

**สิ่งที่ต้องทำต่อ**
- เพิ่มเทสต์ contrast ของคู่สีหลักใน `color-tokens.md` ทั้ง Light และ Dark
- ตัดสินใจสีที่ยังไม่มี token ในหน้า UI สี: สีโครงตอนกำลังโหลด (skeleton), สีหมวดหมู่และหมุดแผนที่, จุดสถานะ "กำลังเดินทาง", ขอบแถบเตือน
