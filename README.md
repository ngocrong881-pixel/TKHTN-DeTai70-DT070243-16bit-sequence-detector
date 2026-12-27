# Đề tài 70: Thiết kế khối IP `seqdetect_ip` phát hiện chuỗi bit cấu hình (1–16 bit) trên SoC MicroBlaze

- **Học phần:** Thiết kế hệ thống nhúng — Khoa Điện tử Vi mạch, Học viện Kỹ thuật Mật mã
- **Sinh viên thực hiện:** Phạm Minh Thắng — MSV: `DT070243`
- **Giảng viên hướng dẫn:** ThS. Nguyễn Thanh Ngọc
- **Phần cứng & Công cụ:** Digilent Arty A7-35T, MicroBlaze (64 KB BRAM), AMD Vivado 2024.1 (VHDL), Vitis Unified IDE 2024.1 (luồng SDT)

---

## Cấu trúc 4 nhánh (Branches) của dự án

Dự án được tổ chức thành 4 nhánh riêng biệt theo từng giai đoạn thiết kế:

| Nhánh | Nội dung |
| :--- | :--- |
| [`ip`](../../tree/ip) | Mã nguồn Custom IP `seqdetect_ip` (100% VHDL: Control Unit FSM 5 trạng thái + Datapath, giao tiếp AXI4-Lite 6 thanh ghi, Testbench XSim `PASS = 7 \| FAIL = 0`, driver `Makefile`) |
| [`vivado`](../../tree/vivado) | Dự án Vivado 2024.1 tích hợp MicroBlaze (64 KB BRAM, 100 MHz, AXI UARTLite 115200 bps), file ràng buộc chân `.xdc` (LED `LD4`) và file phần cứng `.xsa` |
| [`vitis`](../../tree/vitis) | Phần mềm nhúng C trên Vitis Unified IDE 2024.1 (luồng SDT): bộ Self-Test tự động 5 kịch bản (`PASS = 5/5`) và Menu tương tác 7 chức năng qua UART |
| [`baocao`](../../tree/baocao) | Báo cáo học phần PDF (`TKHTN_DeTai70_DT070243.pdf`) và tệp `VideoDemo.txt` chứa liên kết Video Demo thực tế trên kit Digilent Arty A7 |

---

## Kết quả kiểm chứng

- **Mô phỏng RTL (Vivado Simulator 2024.1):** `PASS = 7 | FAIL = 0`
- **Tài nguyên sau Implementation (Arty A7-35T):** Toàn hệ thống `1.571 LUT (7,55%)`, `1.565 FF (3,76%)`, `16 BRAM (32,00%)`; riêng `seqdetect_ip_0` chỉ chiếm `203 LUT`, `260 FF`, `0 BRAM`.
- **Định thời (100 MHz):** `WNS = 2,368 ns`, `WHS = 0,024 ns`, `0` điểm vi phạm.
- **Kiểm thử thực tế trên kit Arty A7:** Self-Test `PASS = 5/5 | FAIL = 0/5`, kiểm chứng đầy đủ Overlap (`MatchCnt = 3`), Non-overlap (`MatchCnt = 1`), Stop-on-Match (`ST_HALT`) và LED phần cứng `LD4`.
- **Video Demo (Google Drive):** https://drive.google.com/drive/folders/13ZSDaWvZttS7qUOnCuq45JpLlwJEU9mp?usp=sharing
