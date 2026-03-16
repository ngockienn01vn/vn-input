# vn-input

Tool nhập tiếng Việt cho Claude Code và terminal. Fix lỗi không gõ được tiếng Việt trong terminal bằng cách dùng editor làm trung gian, kèm normalize Unicode NFC.

## Cài đặt

```bash
git clone https://github.com/ngockienn01vn/vn-input.git
cd vn-input
bash install.sh
source ~/.zshrc
```

## Sử dụng

| Lệnh | Tác dụng |
|------|----------|
| `vn` | Mở editor nhập tiếng Việt → in ra stdout |
| `vnc` | Mở editor → copy vào clipboard |
| `vc` | Mở editor → gửi làm message cho `claude` |
| `vp` | Normalize clipboard hiện tại (fix paste bị vỡ dấu) |

### Ví dụ

```bash
# Nhập tiếng Việt và dùng với claude
vc

# Nhập và pipe sang lệnh khác
vn | some-command

# Fix clipboard bị lỗi Unicode
vp && pbpaste  # macOS

# Normalize từ stdin
echo "vie\u0302t" | vn-input --normalize
```

## Cách hoạt động

1. Mở `$EDITOR` (fallback: `nano`) với file tạm
2. User nhập tiếng Việt bình thường trong editor
3. Khi lưu và thoát, đọc nội dung và normalize sang Unicode NFC
4. Output ra stdout hoặc clipboard

Normalize NFC fix lỗi phổ biến trên macOS: ký tự tiếng Việt bị tách thành base + combining marks (NFD).

## Yêu cầu

- Python 3.6+
- macOS: dùng `pbcopy`/`pbpaste` (có sẵn)
- Linux: cần `xclip` hoặc `xsel` cho clipboard
