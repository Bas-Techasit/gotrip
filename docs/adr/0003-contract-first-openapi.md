# 0003. ออกแบบ API แบบ contract-first ด้วย OpenAPI

- **สถานะ:** Accepted
- **วันที่:** 2026-12-11

## บริบท

แอป iOS และ Backend ต้องเห็นตรงกันเรื่อง path, ชื่อ field, ชนิดข้อมูล และรูปแบบ error
ถ้าแต่ละฝั่งเขียน model เองแยกกัน จะหลุดกันโดยไม่รู้ตัว และเจอปัญหาตอนเดโม

## ตัวเลือกที่พิจารณา

1. **Contract-first** — เขียน `api/openapi.yaml` ก่อน แล้วสร้างโค้ดทั้งสองฝั่งจากไฟล์นี้
   - ข้อดี: สัญญาเป็นแหล่งจริงแหล่งเดียว, ออกแบบ API ก่อนลงมือ, lint ได้, ได้เอกสาร API อัตโนมัติ
   - ข้อเสีย: ต้องตั้ง generator ทั้งสองฝั่ง, แก้ API ต้องแก้ YAML ก่อนทุกครั้ง
2. **Code-first** — เขียน controller ใน Spring แล้วให้ springdoc สร้าง OpenAPI จากโค้ด
   - ข้อดี: เริ่มเร็ว ไม่ต้องเขียน YAML
   - ข้อเสีย: API ถูกออกแบบตามโค้ด ไม่ใช่ตามความต้องการของแอป, ต้องรัน Backend ก่อนถึงจะได้สเปก
3. **ไม่มีสัญญา** — เขียน model เองทั้งสองฝั่ง
   - ข้อเสีย: หลุดกันง่ายที่สุด ไม่มีอะไรตรวจ

## การตัดสินใจ

ใช้ **contract-first**: `api/openapi.yaml` (OpenAPI 3.1) เป็นแหล่งจริง
- ตรวจด้วย Redocly CLI (`make lint-api`) ตามกฎใน `redocly.yaml`
- แอป iOS สร้าง client ด้วย swift-openapi-generator
- Backend สร้าง interface ของ Spring ด้วย openapi-generator แล้ว controller ต้อง implement — ถ้าไม่ตรงสัญญา build พัง

กติกาของสัญญา: path `/api/v1/...` พหูพจน์แบบ kebab-case · field camelCase · วันเวลา ISO 8601 (UTC) · error `application/problem+json` (RFC 7807) · ทุก endpoint ใช้ JWT เว้นแต่ระบุ `security: []`

## ผลที่ตามมา

**ข้อดี**
- ลำดับงานของทุก Story ชัด: แก้สัญญา → Backend → แอป (ตาม Loop ในแผน)
- ได้หน้าเอกสาร API (`make docs-api`) ใช้ประกอบเล่มรายงานได้

**ข้อเสียและความเสี่ยง**
- ยังไม่ได้ทดสอบว่า openapi-generator ทำงานกับ Spring Boot 4.2 ได้เรียบร้อย — แยกเป็น issue ใน E1
- ระหว่างที่ยังไม่มี generator ฝั่งแอปเรียก `/actuator/health` ตรง ๆ ไปก่อน

**สิ่งที่ต้องทำต่อ**
- issue E1: ตั้ง generator ทั้งสองฝั่ง + implement `GET /api/v1/status`
- CI: lint สัญญาทุก PR ที่แก้ `api/**`
