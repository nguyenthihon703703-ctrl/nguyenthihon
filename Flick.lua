#NoEnv
SetWorkingDir %A_ScriptDir%
CoordMode, Mouse, Screen

; CẤU HÌNH VẬN TỐC XOAY (Thay đổi nếu muốn xoay nhanh/chậm hơn)
TocDoXoay := -50  ; Số âm là qua trái, số dương là qua phải. Số càng lớn xoay càng nhanh.
KichThuoc := 40   ; Kích thước ô vuông (pixels)

; Khởi tạo trạng thái và giao diện (GUI)
DangBat := false
Gui, +AlwaysOnTop -Caption +ToolWindow +E0x200
Gui, Color, Red ; Màu sắc ô vuông (Red = Đỏ)
Gui, Show, W%KichThuoc% H%KichThuoc% X100 Y100, NutFlick
Return

; Cho phép nhấn giữ và kéo ô vuông đi chỗ khác
OnMessage(0x201, "WM_LBUTTONDOWN")
WM_LBUTTONDOWN() {
    PostMessage, 0xA1, 2,,, A
}

; Click vào ô vuông để Bật/Tắt chế độ xoay camera
~LButton::
MouseGetPos,,, WinID
WinGetTitle, WinTitle, ahk_id %WinID%
if (WinTitle = "NutFlick")
{
    DangBat := !DangBat ; Đảo trạng thái Bật <-> Tắt
    if (DangBat) {
        Gui, Color, Green ; Đổi sang màu Xanh lá khi BẬT
        SetTimer, XoayCamera, 10 ; Chạy vòng lặp xoay mỗi 10ms
    } else {
        Gui, Color, Red ; Đổi lại màu Đỏ khi TẮT
        SetTimer, XoayCamera, Off ; Tắt vòng lặp xoay
    }
}
Return

; Vòng lặp điều khiển camera xoay sang trái
XoayCamera:
if (DangBat) {
    ; Dùng dllcall để di chuyển chuột mượt và nhanh hơn lệnh thông thường trong game
    DllCall("mouse_event", "UInt", 0x0001, "Int", TocDoXoay, "Int", 0, "UInt", 0, "UInt", 0)
}
Return

; Phím tắt khẩn cấp: Nhấn F4 để tắt hoàn toàn Script
F4::ExitApp
