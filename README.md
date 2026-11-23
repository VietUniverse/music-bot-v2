# Private Music Bot (Discord + Lavalink)

Bot nhạc Discord chạy trên **GitHub Actions**, dùng **public Lavalink v4 node**
(không cần tự dựng Lavalink server).

## Stack

- **discord.js** v14 — Discord API
- **lavalink-client** — Lavalink wrapper
- **Public Lavalink v4 nodes** — `serenetia` (chính) + `millohost` (dự phòng), không tự dựng server
- **GitHub Actions** — runtime, tự restart theo cron

## Setup

### 1. Tạo Discord Bot

1. Vào [Discord Developer Portal](https://discord.com/developers/applications)
2. **New Application** → đặt tên → **Bot** → **Reset Token** → copy token
3. **Bot** → bật **Message Content Intent**
4. **OAuth2 → URL Generator**: scopes `bot`, `applications.commands`; permissions
   `Connect`, `Speak`, `Send Messages`, `Embed Links`, `Use Slash Commands`
5. Mở URL để mời bot vào server

### 2. Cấu hình GitHub Secret

Repo → **Settings → Secrets and variables → Actions → New repository secret**:

| Secret | Giá trị |
|--------|---------|
| `DISCORD_TOKEN` | Token bot Discord |

### 3. Bật Actions

Tab **Actions** → Enable workflows → chạy thử **Run Music Bot** → **Run workflow**.

## Commands

| Command | Mô tả |
|---------|--------|
| `/play <query>` | Phát nhạc (YouTube, SoundCloud, URL) |
| `/skip` | Skip bài hiện tại |
| `/stop` | Dừng & rời voice channel |
| `/queue` | Xem danh sách phát |
| `/nowplaying` | Bài đang phát + progress bar |
| `/pause` | Tạm dừng |
| `/resume` | Tiếp tục |
| `/volume <1-150>` | Chỉnh âm lượng |

## Lưu ý về thời gian chạy

- Mỗi job GitHub Actions tối đa **6 giờ** → cron tự cancel & restart (downtime ~1–2 phút).
- Repo **private** chỉ có **2000 phút Actions/tháng** (gói Free). Một bot chạy 24/7
  cần ~43.200 phút/tháng → **không đủ**. Nếu cần chạy liên tục, dùng VPS hoặc chạy
  trực tiếp trên máy (`npm install` rồi `node bot.js`).
- Không commit `node_modules/`, `Lavalink.jar`, log hay file build (đã nằm trong `.gitignore`).
