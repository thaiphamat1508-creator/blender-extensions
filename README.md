# Blender Extensions

Kho extension Blender. Cài một lần, Blender tự báo khi có bản mới.

## Cài trên một máy

1. Trong Blender, vào **Edit > Preferences > Get Extensions**.
2. Mở **Repositories > [+] > Add Remote Repository**.
3. Dán link sau, bật **Check for Updates on Startup** rồi bấm **Create**:

   ```
   https://thaiphamat1508-creator.github.io/blender-extensions/index.json
   ```

4. Tìm tên addon trong **Get Extensions** và bấm **Install**.

## Addon

| Addon | Blender | Công dụng |
|---|---|---|
| GeoNode Sidebar | 5.2+ | Hiện thông số modifier Geometry Nodes trong thanh bên (phím N), có nút ghim object |
| Viewer Vectors | 5.2+ | Hiện vector của node Viewer thành mũi tên trong viewport và ngay trên node |

## Ra bản mới

Tăng `version` trong `blender_manifest.toml` của addon, rồi chạy:

```powershell
powershell -ExecutionPolicy Bypass -File update.ps1 -Source ..\GeoNodeSidebar
git add -A
git commit -m "Update extensions"
git push
```

Mã nguồn của mỗi addon nằm trong file `.zip` ở thư mục `docs`. Giấy phép: GPL-3.0-or-later.
