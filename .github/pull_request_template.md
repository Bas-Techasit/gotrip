<!-- ชื่อ PR = ข้อความ commit บน main → เขียนตาม Conventional Commits เช่น feat(ios): show trip sections -->

Closes #

## สิ่งที่เปลี่ยน
-

## ภาพหน้าจอ / GIF
<!-- ถ้าแก้แอป: แนบจาก simulator ทุกสถานะที่เกี่ยวข้อง (ปกติ / กำลังโหลด / ว่าง / ผิดพลาด) -->

## ทดสอบอย่างไร
- [ ]

## Checklist (Definition of Done)

**ทั่วไป**
- [ ] ตรวจโค้ดตัวเองในแท็บ Files changed อย่างน้อย 1 รอบ
- [ ] CI เขียว
- [ ] อัปเดต `docs/PRD.md` ถ้าพฤติกรรมต่างจากที่เขียนไว้ (หรือไม่เกี่ยว)

**API** (ข้ามถ้าไม่ได้แก้)
- [ ] แก้ `api/openapi.yaml` ก่อนโค้ด และ `make lint-api` ผ่าน
- [ ] error ใช้ `application/problem+json`

**Backend** (ข้ามถ้าไม่ได้แก้)
- [ ] มี test (unit + integration กับ Testcontainers)
- [ ] migration ของ Flyway เป็นไฟล์ใหม่ ไม่แก้ไฟล์ที่ merge ไปแล้ว

**iOS** (ข้ามถ้าไม่ได้แก้)
- [ ] ไม่มี logic ใน View (MV pattern — logic อยู่ใน model / service)
- [ ] มีสถานะกำลังโหลด / ว่าง / ผิดพลาด ตามบอร์ดใน UI สี และมี Preview ครบ
- [ ] ใช้ Design Token ไม่มีค่าสีหรือระยะเขียนตายตัว
- [ ] เช็ก VoiceOver และ Dynamic Type ขนาดใหญ่สุดแล้ว
- [ ] มี test ของ model / service
