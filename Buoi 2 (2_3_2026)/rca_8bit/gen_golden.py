# Mở file để ghi
with open("golden_tv.txt", "w") as f:
    # Quét toàn bộ các giá trị của A (0->255), B (0->255), và Cin (0->1)
    for a in range(256):
        for b in range(256):
            for cin in range(2):
                # Tính tổng (Python tự xử lý số nguyên lớn)
                total = a + b + cin
                
                # Tách phần Sum (8 bit thấp) và Cout (bit thứ 9)
                sum_val = total & 0xFF
                cout_val = (total >> 8) & 0x1
                
                # Format thành chuỗi nhị phân (có fill số 0 ở đầu cho đủ bit)
                # Cấu trúc: A(8) _ B(8) _ Cin(1) _ Expected_Sum(8) _ Expected_Cout(1)
                vector = f"{a:08b}_{b:08b}_{cin:01b}_{sum_val:08b}_{cout_val:01b}\n"
                f.write(vector)

print("Đã tạo xong file golden_tv.txt với 131,072 test vectors!")