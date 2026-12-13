# 0004. ใช้ MV pattern ในแอป SwiftUI (ไม่ใช้ MVVM)

- **สถานะ:** Accepted
- **วันที่:** 2026-12-12

## บริบท

แผนแรกใช้ MVVM: ทุกหน้ามี ViewModel ถือ state และเรียก service
แต่ SwiftUI ออกแบบให้ View ถือ state ได้เอง (`@State`), ส่งของที่ใช้ร่วมกันผ่าน `@Environment` และมี `@Observable` สำหรับ model ที่หลายหน้าใช้ร่วมกัน
ViewModel จึงกลายเป็นชั้นที่ซ้ำกับสิ่งที่ SwiftUI มีให้ และเพิ่มไฟล์ต่อหน้าโดยไม่จำเป็น

## ตัวเลือกที่พิจารณา

1. **MVVM** — View + ViewModel (`@Observable`) ต่อหน้า
   - ข้อดี: คุ้นเคย, test logic ของหน้าผ่าน ViewModel ได้
   - ข้อเสีย: โค้ดซ้ำ (state อยู่ทั้งใน View และ ViewModel), ส่งต่อ dependency ยาก, ต้องสู้กับกลไกของ SwiftUI เช่น `@Environment` ใช้ใน ViewModel ไม่ได้
2. **MV** — View + Model + Service
   - ข้อดี: ใช้กลไกของ SwiftUI ตรง ๆ, ไฟล์น้อยลง, Preview ง่าย (ฉีด service ตัวปลอมผ่าน Environment)
   - ข้อเสีย: ต้องมีวินัยไม่ใส่ logic ใน View, คนที่คุ้นกับ MVVM อาจถาม

## การตัดสินใจ

ใช้ **MV pattern** ตามกติกานี้

| ชั้น | หน้าที่ | ตัวอย่าง |
| --- | --- | --- |
| View | แสดงผล ถือ state ของหน้าเองด้วย `@State` ดึงของที่ใช้ร่วมกันจาก `@Environment` | `MyTripsView` |
| Model | ข้อมูลและ logic — `struct` / `enum` สำหรับค่า, `@Observable class` เมื่อหลายหน้าใช้ state ร่วมกัน | `BackendStatus.load(using:)` |
| Service | คุยกับโลกภายนอก (API, Keychain, MapKit) เป็น `protocol` ส่งผ่าน Environment | `HealthChecking` |

- **logic ห้ามอยู่ใน View** — View เรียก model/service แล้วแสดงผลเท่านั้น
- **test ที่ model และ service** ไม่ test View โดยตรง
- **Preview ทุกหน้า** ฉีด service ตัวปลอมผ่าน `.environment(...)`

## ผลที่ตามมา

**ข้อดี**
- แต่ละหน้าใช้ไฟล์น้อยลง อ่านง่าย
- ดูได้ทุกสถานะ (กำลังโหลด / ว่าง / ผิดพลาด) ใน Preview โดยไม่ต้องเปิด Backend

**ข้อเสียและความเสี่ยง**
- ถ้า logic ไปอยู่ใน View จะ test ไม่ได้ — ตรวจใน self-review ทุก PR
- หน้าที่ซับซ้อนมาก (เช่น แผนเดินทาง: ย้ายวัน, เลิกทำ) ต้องแยก model `@Observable` ของหน้านั้นออกมา

**สิ่งที่ต้องทำต่อ**
- เพิ่มข้อ "ไม่มี logic ใน View" ใน checklist ของ PR template (#11)
