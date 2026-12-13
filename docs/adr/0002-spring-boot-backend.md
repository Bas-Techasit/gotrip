# 0002. ใช้ Java Spring Boot เป็น Backend

- **สถานะ:** Accepted
- **วันที่:** 2026-12-08

## บริบท

Backend ต้องมี REST API, ฐานข้อมูล PostgreSQL พร้อม migration, auth ด้วย JWT, error แบบ RFC 7807, health check, test กับฐานข้อมูลจริง และ Docker image สำหรับ staging
ผู้พัฒนาทำคนเดียว มีเวลาประมาณ 7 เดือน จึงเลือกเทคโนโลยีที่ถนัด

## การตัดสินใจ

ใช้ **Java 25 (LTS) + Spring Boot 4.x + Gradle (Kotlin DSL)** กับ PostgreSQL, Spring Data JPA และ Flyway

## ผลที่ตามมา

**ข้อดี**
- ความต้องการใน PRD ข้อ 7 ทำได้ด้วยของที่มีในตัว — `ProblemDetail` (RFC 7807), Actuator (health), Spring Security (JWT), Testcontainers, `bootBuildImage` (Docker image)
- Spring Boot Docker Compose support เปิด Postgres ให้เองตอน `bootRun`

**ข้อเสียและความเสี่ยง**
- ใช้หน่วยความจำและเวลาเริ่มทำงานมากกว่าบางทางเลือก — ไม่เป็นปัญหาสำหรับ localhost
- ตั้งค่า Spring Security และ JPA ครั้งแรกซับซ้อน — รับมือด้วยการทำ E2 เป็น vertical slice เล็กก่อน
