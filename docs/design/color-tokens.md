# Color tokens

รายการสีของแอป iOS ที่ใช้งานจริง · แหล่งจริงคือ `apps/ios/GoTrip/GoTrip/DesignSystem/Colors.xcassets`
แก้สีเมื่อไหร่ ให้แก้ทั้ง Color Set และตารางนี้ใน PR เดียวกัน · ที่มาของการตัดสินใจอยู่ใน [ADR 0005](../adr/0005-color-tokens-asset-catalog.md)

## Semantic token (38 ตัว)

หน้าจอเรียกด้วยชื่อ token เท่านั้น เช่น `.foregroundStyle(.textPrimary)`

### Brand

| Token | ใช้กับ | Light (Any) | Dark |
| --- | --- | --- | --- |
| `brandPrimary` | ปุ่มหลัก ลิงก์ ไอคอนที่เลือก | blue/700 · `#0D47A1` | blue/200 · `#A8CAFF` |
| `brandPrimaryPressed` | ปุ่มหลักตอนกด | blue/800 · `#002F78` | blue/300 · `#86B5FF` |

### Accent

| Token | ใช้กับ | Light (Any) | Dark |
| --- | --- | --- | --- |
| `accentOrange` | ป้ายนับถอยหลัง จุดเน้น | orange/500 · `#FF9800` | orange/400 · `#FFAA2E` |
| `accentYellow` | สีเน้นรอง | yellow/500 · `#F6C90E` | yellow/400 · `#FFD93A` |

### Text

| Token | ใช้กับ | Light (Any) | Dark |
| --- | --- | --- | --- |
| `textPrimary` | ตัวอักษรหลัก | navy/900 · `#232D43` | gray/50 · `#F8F9FA` |
| `textSecondary` | ตัวอักษรรอง คำอธิบาย | gray/600 · `#6E6E7D` | navy/200 · `#DCE4F8` |
| `textDisabled` | ตัวอักษรของปุ่มหรือช่องที่ใช้ไม่ได้ | gray/400 · `#9797A5` | navy/500 · `#8796B8` |
| `textOnPrimary` | ตัวอักษรบนปุ่มหลัก | white · `#FFFFFF` | navy/900 · `#232D43` |
| `textOnDestructive` | ตัวอักษรบนปุ่มลบ | white · `#FFFFFF` | navy/900 · `#232D43` |
| `textDestructive` | ข้อความผิดพลาดใต้ช่องกรอก | red/600 · `#C32623` | red/200 · `#FF9D9B` |
| `textOnAccent` | ตัวอักษรบนพื้นสีเน้น | navy/900 · `#232D43` | navy/900 · `#232D43` |
| `textOnInverse` | ตัวอักษรหลักในข้อความเด้ง | white · `#FFFFFF` | navy/900 · `#232D43` |
| `textOnInverseSecondary` | ตัวอักษรรองในข้อความเด้ง | gray/200 · `#C3C3CE` | gray/600 · `#6E6E7D` |
| `textOnInverseAccent` | ปุ่ม "เลิกทำ" ในข้อความเด้ง | orange/300 · `#FFBD5C` | orange/800 · `#854F00` |

### Surface

| Token | ใช้กับ | Light (Any) | Dark |
| --- | --- | --- | --- |
| `backgroundPrimary` | พื้นหลังหน้าจอ | gray/50 · `#F8F9FA` | navy/900 · `#232D43` |
| `surfaceCard` | การ์ด ชีต | white · `#FFFFFF` | navy/800 · `#384460` |
| `surfaceControl` | ปุ่มรอง ช่องค้นหา | navy/100 · `#EDF2FD` | navy/800 · `#384460` |
| `surfaceControlPressed` | ปุ่มรองตอนกด | navy/200 · `#DCE4F8` | navy/700 · `#4F5D7D` |
| `surfaceDisabled` | พื้นปุ่มที่กดไม่ได้ | gray/100 · `#DADAE3` | navy/700 · `#4F5D7D` |
| `surfaceAvatar` | พื้นรูปโปรไฟล์ที่ยังไม่มีรูป | navy/300 · `#CBD7F2` | navy/700 · `#4F5D7D` |
| `surfaceInverse` | พื้นข้อความเด้ง | navy/900 · `#232D43` | gray/50 · `#F8F9FA` |

### Border

| Token | ใช้กับ | Light (Any) | Dark |
| --- | --- | --- | --- |
| `borderDefault` | เส้นแบ่ง ขอบการ์ด | gray/100 · `#DADAE3` | navy/700 · `#4F5D7D` |
| `borderInput` | ขอบช่องกรอก | gray/500 · `#828291` | navy/500 · `#8796B8` |

### Status

| Token | ใช้กับ | Light (Any) | Dark |
| --- | --- | --- | --- |
| `statusSuccess` | ไอคอนสำเร็จ | green/800 · `#2A752D` | green/400 · `#77E97C` |
| `statusDestructive` | ปุ่มลบ | red/600 · `#C32623` | red/300 · `#FF7572` |
| `statusDestructivePressed` | ปุ่มลบตอนกด | red/700 · `#A11714` | red/200 · `#FF9D9B` |
| `statusSuccessSubtle` | พื้นแถบสำเร็จ | green/100 · `#D1FFD3` | green/900 · `#1C581E` |
| `onStatusSuccessSubtle` | ตัวอักษรบนแถบสำเร็จ | green/800 · `#2A752D` | green/100 · `#D1FFD3` |
| `statusInfoSubtle` | พื้นแถบข้อมูล | blue/50 · `#EDF4FF` | blue/900 · `#001F4F` |
| `onStatusInfoSubtle` | ตัวอักษรบนแถบข้อมูล | blue/700 · `#0D47A1` | blue/100 · `#CADFFF` |
| `statusNeutralSubtle` | พื้นแถบทั่วไป | gray/50 · `#F8F9FA` | navy/700 · `#4F5D7D` |
| `onStatusNeutralSubtle` | ตัวอักษรบนแถบทั่วไป | gray/800 · `#474754` | gray/100 · `#DADAE3` |
| `statusDestructiveSubtle` | พื้นแถบข้อผิดพลาด | red/50 · `#FFEDED` | red/900 · `#5D0401` |
| `onStatusDestructiveSubtle` | ตัวอักษรบนแถบข้อผิดพลาด | red/600 · `#C32623` | red/100 · `#FFC5C4` |
| `statusWarningSubtle` | พื้นแถบเตือน | orange/50 · `#FFF4E5` | orange/900 · `#5C3700` |
| `onStatusWarningSubtle` | ตัวอักษรบนแถบเตือน | orange/800 · `#854F00` | orange/100 · `#FFE2B7` |

### Segmented

| Token | ใช้กับ | Light (Any) | Dark |
| --- | --- | --- | --- |
| `segmentedTrack` | รางของ segmented control | navy/100 · `#EDF2FD` | navy/800 · `#384460` |
| `segmentedThumb` | ตัวเลือกที่เลือกอยู่ | white · `#FFFFFF` | navy/700 · `#4F5D7D` |

## ผลเช็ก contrast (WCAG 2.1)

ตัวอักษรต้อง ≥ 4.5 · ขอบช่องกรอกต้อง ≥ 3 · `textDisabled` ได้รับการยกเว้นตาม WCAG 1.4.3

| คู่สี | ใช้กับ | Light | Dark |
| --- | --- | --- | --- |
| `textPrimary` บน `surfaceCard` | ตัวอักษรหลักบนการ์ด | 13.74 | 9.21 |
| `textSecondary` บน `surfaceCard` | ตัวอักษรรองบนการ์ด | 5.01 | 7.62 |
| `textPrimary` บน `backgroundPrimary` | ตัวอักษรหลักบนพื้นหลัง | 13.04 | 13.04 |
| `brandPrimary` บน `surfaceCard` | ลิงก์บนการ์ด | 8.63 | 5.80 |
| `brandPrimary` บน `surfaceControl` | ตัวอักษรแบรนด์บนปุ่มรอง | 7.69 | 5.80 |
| `textOnPrimary` บน `brandPrimary` | ปุ่มหลัก | 8.63 | 8.22 |
| `textDestructive` บน `surfaceCard` | ข้อความผิดพลาด | 5.80 | 4.87 |
| `textOnDestructive` บน `statusDestructive` | ปุ่มลบ | 5.80 | 5.26 |
| `textOnDestructive` บน `statusDestructivePressed` | ปุ่มลบตอนกด | 7.92 | 6.90 |
| `textOnAccent` บน `accentOrange` | ป้ายสีส้ม | 6.38 | 7.23 |
| `onStatusSuccessSubtle` บน `statusSuccessSubtle` | แถบสำเร็จ | 5.15 | 7.69 |
| `onStatusInfoSubtle` บน `statusInfoSubtle` | แถบข้อมูล | 7.80 | 11.85 |
| `onStatusNeutralSubtle` บน `statusNeutralSubtle` | แถบทั่วไป | 8.67 | 4.73 |
| `onStatusDestructiveSubtle` บน `statusDestructiveSubtle` | แถบข้อผิดพลาด | 5.13 | 9.46 |
| `onStatusWarningSubtle` บน `statusWarningSubtle` | แถบเตือน | 6.20 | 8.40 |
| `textOnInverse` บน `surfaceInverse` | ข้อความเด้ง | 13.74 | 13.04 |
| `textOnInverseSecondary` บน `surfaceInverse` | ตัวอักษรรองในข้อความเด้ง | 7.87 | 4.76 |
| `textOnInverseAccent` บน `surfaceInverse` | ปุ่ม "เลิกทำ" | 8.30 | 6.39 |
| `borderInput` บน `surfaceCard` | ขอบช่องกรอก (ไม่ใช่ตัวอักษร) | 3.78 | 3.27 |

## Primitive palette

ค่าดิบ ไม่อยู่ใน Asset Catalog ใช้อ้างอิงเท่านั้น

| ระดับ | blue | navy | gray | red | orange | green | yellow |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 50 | `#EDF4FF` | `#FBFCFF` | `#F8F9FA` | `#FFEDED` | `#FFF4E5` | `#F3FFF4` | `#FFFAE7` |
| 100 | `#CADFFF` | `#EDF2FD` | `#DADAE3` | `#FFC5C4` | `#FFE2B7` | `#D1FFD3` | `#FFF2BB` |
| 200 | `#A8CAFF` | `#DCE4F8` | `#C3C3CE` | `#FF9D9B` | `#FFCF8A` | `#AEFFB2` | `#FFE990` |
| 300 | `#86B5FF` | `#CBD7F2` | `#ADADBA` | `#FF7572` | `#FFBD5C` | `#8CFF91` | `#FFE165` |
| 400 | `#64A1FF` | `#A8B5D5` | `#9797A5` | `#FF4D49` | `#FFAA2E` | `#77E97C` | `#FFD93A` |
| 500 | `#3F86F3` | `#8796B8` | `#828291` | `#E53935` | `#FF9800` | `#60CC65` | `#F6C90E` |
| 600 | `#2264CA` | `#6A789B` | `#6E6E7D` | `#C32623` | `#D68000` | `#4CAF50` | `#CDA500` |
| 700 | `#0D47A1` | `#4F5D7D` | `#5A5A68` | `#A11714` | `#AD6700` | `#3A923D` | `#A48500` |
| 800 | `#002F78` | `#384460` | `#474754` | `#7F0C09` | `#854F00` | `#2A752D` | `#7C6400` |
| 900 | `#001F4F` | `#232D43` | `#35353F` | `#5D0401` | `#5C3700` | `#1C581E` | `#534300` |

`white` = `#FFFFFF`
