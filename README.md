# YuseiHub v6.1 — Tết 2027 Edition

Web Portal & Web Hop chính thức cho **YuseiHub v6.1 Tết 2027** (Blox Fruits — 8 chế độ, không Key, tương thích PC & Mobile), triển khai tại **[yuseihub.vercel.app](https://yuseihub.vercel.app)**.

## Khởi Chạy Nhanh (Loadstring)
Mở menu chọn 8 chế độ:
```lua
getgenv().YuseiHub_Mode = nil
loadstring(game:HttpGet("https://yuseihub.vercel.app/api/s?m=loader"))()
```

Hoặc chọn thẳng 1 trong 8 chế độ (`main`, `kaitun_main`, `kaitun_max`, `kaitun_levi`, `kaitun_farmfruit`, `kaitun_boss`, `menuhop`, `fluent`):
```lua
getgenv().YuseiHub_Mode = "main"
loadstring(game:HttpGet("https://yuseihub.vercel.app/api/s?m=loader"))()
```

> Mã nguồn các tệp script được đóng gói kín trên máy chủ Vercel (không lưu công khai trong kho GitHub).
