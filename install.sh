#!/usr/bin/env bash
set -e

BIN_DIR="$HOME/.local/bin"
ZSHRC="$HOME/.zshrc"
BASHRC="$HOME/.bashrc"

echo "→ Cài vn-input..."

mkdir -p "$BIN_DIR"
cp bin/vn-input "$BIN_DIR/vn-input"
chmod +x "$BIN_DIR/vn-input"

# Đảm bảo ~/.local/bin có trong PATH
ensure_path() {
    local rc="$1"
    if [[ -f "$rc" ]] && ! grep -q 'local/bin' "$rc"; then
        echo '' >> "$rc"
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$rc"
        echo "  ✓ Đã thêm PATH vào $rc"
    fi
}

# Thêm shell functions
add_functions() {
    local rc="$1"
    if [[ ! -f "$rc" ]]; then return; fi
    if grep -q 'vn-input functions' "$rc"; then
        echo "  ↩ Shell functions đã có trong $rc, bỏ qua"
        return
    fi
    cat >> "$rc" << 'SHELL_FUNCTIONS'

# vn-input functions
function vn()  { vn-input "$@"; }
function vnc() { vn-input --clip "$@"; }
function vc()  {
    local msg
    msg=$(vn-input 2>/dev/null) || return 1
    claude "$msg"
}
function vp()  {
    local normalized
    if [[ "$(uname)" == "Darwin" ]]; then
        normalized=$(pbpaste | vn-input --normalize 2>/dev/null) || return 1
        echo "$normalized" | pbcopy
    else
        normalized=$(xclip -o -selection clipboard | vn-input --normalize 2>/dev/null) || return 1
        echo "$normalized" | xclip -selection clipboard
    fi
    echo "✓ Clipboard đã normalize NFC" >&2
}
SHELL_FUNCTIONS
    echo "  ✓ Đã thêm shell functions vào $rc"
}

ensure_path "$ZSHRC"
ensure_path "$BASHRC"
add_functions "$ZSHRC"
add_functions "$BASHRC"

echo ""
echo "✓ Cài xong! Chạy lệnh sau để áp dụng ngay:"
echo "    source ~/.zshrc    # hoặc source ~/.bashrc"
echo ""
echo "Lệnh có sẵn:"
echo "  vn    → mở editor nhập tiếng Việt, in ra stdout"
echo "  vnc   → mở editor, copy vào clipboard"
echo "  vc    → mở editor, gửi làm message cho claude"
echo "  vp    → normalize clipboard (fix paste bị vỡ dấu)"
