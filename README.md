# Private Music Bot (Discord + Lavalink)

Bot nhạc Discord chạy 24/7 trên **GitHub Actions**, dùng các **public Lavalink v4 node**
(không cần tự dựng Lavalink server).

## Stack

- **discord.js** v14 — Discord API
- **lavalink-client** — Lavalink wrapper
- **Lavalink public nodes** — audio server (serenetia, millohost)
- **GitHub Actions** — runtime, tự restart theo cron

## Cấu trúc bot

Cùng một `bot.js` chạy được 3 instance, mỗi instance ưu tiên một node khác nhau
qua biến `BOT_NODE_INDEX`:

| Workflow | File | BOT_NODE_INDEX | Secret token |
|----------|------|----------------|--------------|
| Run Music Bot | `.github/workflows/run.yml` | 0 | `DISCORD_TOKEN` |
| Run Music Bot 2 | `.github/workflows/run-bot2.yml` | 1 | `DISCORD_TOKEN_2` |
| Run Music Bot 3 | `.github/workflows/run-bot3.yml` | 2 | `DISCORD_TOKEN_3` |

Mỗi workflow có cron riêng và tự restart trước khi chạm giới hạn 6 giờ của job.

## Setup

### 1. Tạo Discord Bot (làm 3 lần cho 3 bot)

1. Vào [Discord Developer Portal](https://discord.com/developers/applications)
2. **New Application** → đặt tên → **Bot** → **Reset Token** → copy token
3. **Bot** → bật **Message Content Intent**
4. **OAuth2 → URL Generator**: scopes `bot`, `applications.commands`; permissions
   `Connect`, `Speak`, `Send Messages`, `Embed Links`, `Use Slash Commands`
5. Mở URL để mời bot vào server

### 2. Cấu hình GitHub Secrets

Repo → **Settings → Secrets and variables → Actions → New repository secret**:

| Secret | Giá trị |
|--------|---------|
| `DISCORD_TOKEN` | Token bot 1 |
| `DISCORD_TOKEN_2` | Token bot 2 |
| `DISCORD_TOKEN_3` | Token bot 3 |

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

## Lưu ý

- Job GitHub Actions tối đa **6 giờ** → cron tự cancel & restart (downtime ~1–2 phút).
- Repo **private** chỉ có **2000 phút Actions/tháng** (gói Free), không đủ cho 3 bot
  chạy 24/7. Cân nhắc chạy ít bot hơn, hoặc dùng runner/VPS riêng.
- Không commit `node_modules/`, `Lavalink.jar`, log hay file build (đã nằm trong `.gitignore`).
