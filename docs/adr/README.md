# Architecture Decision Records (ADR)

บันทึกการตัดสินใจทางเทคนิคที่สำคัญของ GoTrip — ไฟล์ละ 1 การตัดสินใจ
ใช้ตอบคำถาม "ทำไมถึงเลือกแบบนี้" ได้แม้ผ่านไปหลายเดือน

| # | เรื่อง | สถานะ | วันที่ |
| --- | --- | --- | --- |
| [0001](0001-monorepo.md) | ใช้ monorepo เดียวสำหรับแอป Backend และสัญญา API | Accepted | 2026-12-10 |
| [0002](0002-spring-boot-backend.md) | ใช้ Java Spring Boot เป็น Backend | Accepted | 2026-12-08 |
| [0003](0003-contract-first-openapi.md) | ออกแบบ API แบบ contract-first ด้วย OpenAPI | Accepted | 2026-12-11 |
| [0004](0004-mv-pattern.md) | ใช้ MV pattern ในแอป SwiftUI (ไม่ใช้ MVVM) | Accepted | 2026-12-12 |
| [0005](0005-color-tokens-asset-catalog.md) | เก็บสีของแอปใน Asset Catalog เฉพาะชั้น semantic | Accepted | 2026-12-19 |

## เขียน ADR ใหม่เมื่อไหร่

เมื่อการตัดสินใจนั้น **เปลี่ยนกลับยาก** หรือ **มีคนจะถามว่าทำไม** เช่น เลือก framework, รูปแบบสถาปัตยกรรม, วิธีเก็บข้อมูล, วิธี auth
เรื่องเล็กที่แก้ได้ใน PR เดียว (ชื่อตัวแปร, สีปุ่ม) ไม่ต้องเขียน

## วิธีเขียน

1. คัดลอก [0000-template.md](0000-template.md) เป็น `NNNN-ชื่อสั้น-ภาษาอังกฤษ.md` (เลขถัดไป)
2. เขียนในขณะตัดสินใจ ไม่ใช่ย้อนหลังหลายเดือน
3. เปิด PR พร้อมโค้ดที่เกี่ยวข้อง (ถ้ามี) แล้วเพิ่มแถวในตารางด้านบน

## กติกา

- **ADR ที่ Accepted แล้วไม่แก้เนื้อหา** — ถ้าเปลี่ยนใจ ให้เขียน ADR ใหม่ แล้วเปลี่ยนสถานะของตัวเดิมเป็น `Superseded by NNNN`
- สถานะที่ใช้: `Proposed` → `Accepted` → (`Deprecated` | `Superseded by NNNN`)
