# P4rkour4fun 2.0

Game parkour chạy trên mái nhà, chơi ngay trên trình duyệt. Server Node đi kèm lo tài khoản, token hồi sinh, skin premium và lưu tiến trình.

## Chạy thử (Windows, macOS, Linux)

1. Cài [Node.js](https://nodejs.org) bản 18 trở lên.
2. Mở PowerShell (hoặc Terminal) trong thư mục này, gõ `node server.js --dev` (hoặc `npm run dev`). Tắt server: Ctrl+C.
3. Mở http://localhost:3000. Ở chế độ thử có nút nạp token thử và nút mở khoá skin thử.

Đừng mở thẳng file `public/index.html` (địa chỉ `file:///...`): trình duyệt sẽ chặn các file JS dạng module, game chỉ hiện hướng dẫn chạy server.
Mở bằng Live Server của VS Code vẫn chơi được, nhưng sẽ không có tài khoản.

**Dữ liệu từ bản cũ:** chép thư mục `data/` của bản cũ vào thư mục này. Tài khoản, token và skin đã mua vẫn giữ nguyên.

## Chạy thật

Đặt biến môi trường theo `.env.example` (để `DEV_MODE=0`), chạy `npm start` sau HTTPS (Nginx/Cloudflare).
Dữ liệu người chơi nằm ở `data/db.json`. Server tự sao lưu mỗi ngày vào `data/backups/` (giữ 7 bản gần nhất); vẫn nên chép thư mục `data/` ra chỗ khác định kỳ. Muốn khôi phục: tắt server, chép một bản trong `data/backups/` đè lên `data/db.json`, chạy lại.

## Có gì mới ở bản 2.0

- **Sửa lỗi:** HUD không còn đè lên nút (chuyển sang HTML), hết vệt màu trời trong hố, `npm run dev` chạy được trên Windows, iPhone đời cũ (Safari dưới 16) không còn đứng hình, cảm ứng nhiều ngón (nhấc ngón nhảy không mất trượt), iPhone có tiếng.
- **Dễ chơi trên điện thoại:** xoay ngang là khung chơi chiếm hết màn hình, có nút toàn màn hình, có nhắc xoay ngang.
- **Sảnh chính:** mở game là vào sảnh. Skin đang dùng chạy tại chỗ giữa màn, đổi bản đồ bằng nút ◀ ▶ (hoặc phím ← →), bấm Chạy để vào lượt. Tủ đồ, Nhiệm vụ và Cài đặt gộp vào nút ☰. Chạm vào nhân vật để mở tủ đồ. Màn Tạm dừng và Ngã rồi có nút Về sảnh.
- **Tạm dừng:** phím P / Esc / nút ⏸, tự dừng khi chuyển tab.
- **Âm thanh và hiệu ứng** cho mọi skin, có hiệu ứng khi ngã.
- **Xu** trên mái nhà và **3 vật phẩm**: khiên (đỡ 1 lần va trong 20 giây), nam châm hút xu (10 giây), xu ×2 (12 giây). Ô vật phẩm trên HUD hiện số giây còn lại.
- **Động tác parkour:** lộn khi tiếp đất (bấm ↓ ngay trước khi chạm đất), đu zipline qua khoảng trống rộng, nhảy sát chướng ngại / trượt dưới vật treo để nối **combo** (combo càng cao xu càng nhiều, tối đa ×3).
- **Chướng ngại mới theo quãng đường:** zipline (150 m), mái nứt sập (450 m), lò xo + tường cao (600 m), chim/drone lượn lên xuống (800 m). Sau 455 m tốc độ vẫn tăng chậm tới 620.
- **Tủ đồ:** 4 skin và 4 vệt chạy mua bằng xu (skin premium trả tiền giữ nguyên).
- **3 nhiệm vụ mỗi ngày** + 12 thành tựu, kỷ lục riêng từng bản đồ.
- **Lưu tiến trình lên server** khi đăng nhập: đổi máy vẫn còn. Đang chơi khách mà đăng nhập thì tiến trình trên máy được gộp vào tài khoản.
- **Tài khoản người chơi** (nút tên / hình người trên thanh trên cùng; nút $ giờ chỉ là cửa hàng):
  - Hồ sơ: tên hiển thị có dấu, thống kê (lượt chạy, tổng quãng đường, xu đã kiếm, thành tựu, kỷ lục từng bản đồ).
  - Mã khôi phục: tạo tài khoản là nhận một mã (kiểu `K7QF-2M9X-PL4D`), quên mật khẩu thì nhập mã để đặt lại, không cần email. Mã chỉ hiện một lần, dùng xong được cấp mã mới.
  - Đổi mật khẩu (các máy khác bị đăng xuất), tạo mã khôi phục mới, đăng xuất các máy khác, xoá tài khoản (phải nhập mật khẩu).
  - Tài khoản tạo trước khi có tính năng này chưa có mã: vào Hồ sơ → Tạo mã khôi phục mới.
- Giao diện làm lại theo màu của game, font lưu ngay trong `public/fonts` (không gọi Google Fonts).

## Kiểm tra

- `npm test`: 28 bài test cho luật tiến trình, màn chơi (chạy mô phỏng 3000 m trên cả 4 bản đồ, lò xo, zipline, mái nứt, khiên…) và server.
- Mở http://localhost:3000/?debug để có biến `PK` trong console. Ví dụ `PK.S.dist = 800 * 40` để nhảy tới 800 m, `PK.store.prog.coins = 5000` để thử mua đồ.

## Cấu trúc

```
server.js            máy chủ: tài khoản (mã khôi phục, đổi mật khẩu, xoá), token, skin premium, tiến trình, sao lưu, file tĩnh
public/index.html    khung trang
public/css/style.css giao diện
public/fonts/        font (giấy phép SIL OFL)
public/js/
  main.js      khởi động, vòng lặp game, nối các phần lại
  world.js     logic màn chơi: vật lý, sinh màn, va chạm, xu, vật phẩm, động tác (không vẽ, không DOM)
  config.js    kích thước, vật lý, tốc độ, mốc xuất hiện, bản đồ
  draw.js      vẽ màn chơi
  chars.js     danh sách skin, hàm vẽ nhân vật, vệt chạy
  fx.js        hạt, chữ bay, rung màn
  audio.js     âm thanh
  input.js     bàn phím, cảm ứng
  ui.js        HUD, menu, cài đặt, tủ đồ, nhiệm vụ
  account.js   tài khoản (đăng nhập, hồ sơ, bảo mật) + cửa hàng (token, skin premium)
  progress.js  luật xu / đồ / nhiệm vụ / thành tựu (dùng chung với server.js)
  store.js     lưu tiến trình trên máy, đồng bộ server
  net.js       gọi API
  i18n.js      chữ Tiếng Việt / English
tests/         test
```

## Muốn chỉnh nhanh

- Độ khó, tốc độ, quãng đường xuất hiện chướng ngại: `config.js` (`speedAt`, `UNLOCK`).
- Giá đồ mua bằng xu: `progress.js` (`CATALOG`).
- Nhiệm vụ và thành tựu: `progress.js` (`MISSIONS`, `ACH`), chữ hiển thị trong `i18n.js`.
- Thêm skin mua bằng xu: `chars.js` (`COIN_SKINS` + hàm vẽ trong `EXTRA`) và thêm giá vào `CATALOG`.
- Thêm chữ mới: `i18n.js`, thêm cùng một khoá cho cả `vi` và `en`.

## Trước khi public

- Thay skin Batman, Spider-Man (`chars.js`) và meme Trollface (`draw.js`, hàm `drawCam`) bằng nhân vật tự thiết kế.
- Điền email liên hệ trong `public/privacy.html`.
- Thanh toán thật: xem phần dưới.

## Luồng nạp tiền

1. Người chơi bấm `$` → đăng nhập → chọn ví → server tạo đơn ($0.88 = 8 token) và trả link ví.
2. Ví gọi `POST /api/webhook/<momo|zalopay|paypal>` với header `x-signature` = HMAC-SHA256(thân request, `<VÍ>_SECRET`).
3. Server kiểm tra chữ ký + đúng số tiền rồi cộng token (mỗi đơn chỉ cộng 1 lần). Game tự nhận token.

Cần làm thêm trước khi mở bán thật: đăng ký tài khoản merchant với từng ví (MoMo, ZaloPay, PayPal mỗi bên có API tạo đơn và định dạng chữ ký riêng), thay đoạn `topup/create` và đoạn xác thực `webhook` trong `server.js` theo tài liệu của ví đó. Hiện tại là khung chung (HMAC đơn giản) để nối vào.

## Skin premium ($3.99, mở khoá vĩnh viễn)

- 3 skin: `hype`, `king`, `cyber` (khai báo ở `SKINS` trong `server.js` và `public/js/chars.js`).
- Luồng mua: Tủ đồ → "Mua – $3.99" → đăng nhập → chọn ví → webhook báo `paid` → server thêm skin vào tài khoản.
- Chế độ thử: có nút "Mở khoá thử".
- Đổi giá: sửa `cents` trong `SKINS` (server) và hằng `PR` (`chars.js`).
- Ảnh/âm thanh riêng cho từng skin: xem `public/skins/README.txt`.

