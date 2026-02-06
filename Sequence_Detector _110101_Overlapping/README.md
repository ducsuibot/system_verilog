# Sequence Detector "110101" (Overlapping)

Thiết kế bộ phát hiện chuỗi **110101** (Overlapping) sử dụng máy trạng thái **Mealy**, viết bằng **SystemVerilog**.

Mạch hoạt động với chu kỳ **5 giây** (nhờ bộ chia xung) để dễ dàng thao tác bằng tay.

## FSM Diagram
<p align="center">
  <img src="Sequence_Detector%20_110101_Overlapping/image.png" width="400">
</p>

## Demo on FPGA
<p align="center">
  <img src="Sequence_Detector%20_110101_Overlapping/video.gif" width="500">
</p>

## Source Files
* **`sequence_detector_110101.sv`**: Core FSM logic (Mealy Machine).
* **`top_module_5s.sv`**: Top-level module chứa bộ chia xung (50MHz → 0.2Hz) để test bằng mắt thường.
