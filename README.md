# 🎙️ Auto Voice Bot

A Discord bot that automatically creates **private voice channels** for users, with a full-featured button control panel and a secure web admin panel.

**Bot tag:** `Auto voice#8019`  
**Stack:** Node.js · TypeScript · discord.js v14 · Express v5 · PostgreSQL · React + Vite

---

## ✨ Features

| Feature | Details |
|---|---|
| 🎙️ Auto voice rooms | Join one channel → get your own private room instantly |
| 🎛️ Button control panel | 11 buttons: lock, hide, kick, rename, limit, transfer & more |
| 💬 10 slash commands | `/setup` `/help` `/rename` `/kick` `/lock` `/unlock` `/limit` `/claim` `/info` `/report` |
| 📋 Help reports | Users submit `/report`; bot DMs owner + saved to DB |
| 🖥️ Web admin panel | Live dashboard for servers, rooms, and reports |
| 🔐 Database auth | Only DB-seeded admins can access the panel |
| 🧹 Auto cleanup | Voice room + control panel message deleted when room empties |

---

## 🗂️ Project Structure

```
auto-voice-bot/
├── artifacts/
│   ├── api-server/              # Discord bot + Express API
│   │   └── src/
│   │       ├── bot/
│   │       │   ├── handlers/
│   │       │   │   ├── slashCommands.ts   # /setup /help /rename /kick /lock /unlock /limit /claim /info /report
│   │       │   │   ├── voiceState.ts      # Auto room creation & deletion
│   │       │   │   └── interactions.ts    # Button & modal handlers
│   │       │   ├── config.ts              # Channel names & constants
│   │       │   ├── embeds.ts              # Discord embed builders
│   │       │   ├── modals.ts              # Discord modal builders
│   │       │   ├── store.ts               # In-memory room state
│   │       │   └── index.ts               # Bot client & event loop
│   │       ├── routes/
│   │       │   ├── admin.ts               # Protected API: stats, guilds, rooms, reports
│   │       │   ├── auth.ts                # Login / logout / session
│   │       │   └── health.ts              # GET /api/health
│   │       └── middleware/
│   │           └── adminAuth.ts           # Bearer token middleware
│   │
│   └── admin-panel/             # React + Vite web admin panel
│       └── src/
│           ├── pages/
│           │   ├── dashboard.tsx          # Live stats overview
│           │   ├── guilds.tsx             # Server list & setup
│           │   ├── rooms.tsx              # Active voice rooms
│           │   ├── commands.tsx           # Command reference
│           │   ├── reports.tsx            # Help reports with status
│           │   └── login.tsx              # Admin login page
│           ├── components/
│           │   └── layout.tsx             # Sidebar navigation
│           └── lib/
│               └── auth.tsx               # Auth context & hooks
│
└── lib/
    └── db/                      # Drizzle ORM + PostgreSQL
        ├── src/
        │   └── schema/
        │       └── admin.ts               # Tables: admin_users · admin_sessions · help_reports
        ├── drizzle.config.ts
        └── seed.mjs                       # ← Run this to create the default admin
```

---

## 🚀 Quick Start (Local)

### 1. Prerequisites

- [Node.js 18+](https://nodejs.org)
- [pnpm 8+](https://pnpm.io) — `npm install -g pnpm`
- PostgreSQL database running locally

### 2. Clone & Install

```bash
git clone https://github.com/yourusername/auto-voice-bot.git
cd auto-voice-bot
pnpm install
```

### 3. Configure Environment

```bash
cp .env.example .env
```

Edit `.env` and fill in your values:

```env
DISCORD_TOKEN=your_bot_token_here
DATABASE_URL=postgresql://user:password@localhost:5432/autovoice
PORT=8080
NODE_ENV=development
```

### 4. Set Up Database

```bash
# Create tables
pnpm --filter @workspace/db run push

# Seed default admin user (admin / admin123)
node lib/db/seed.mjs
```

### 5. Run the Bot & API

```bash
pnpm --filter @workspace/api-server run dev
```

### 6. Run the Admin Panel (separate terminal)

```bash
pnpm --filter @workspace/admin-panel run dev
```

Admin panel available at: `http://localhost:5173/admin`  
Login: `admin` / `admin123` — **change this immediately!**

---

## 🤖 Discord Bot Setup

1. Go to [Discord Developer Portal](https://discord.com/developers/applications)
2. **New Application** → give it a name
3. Go to **Bot** tab → **Reset Token** → copy the token → paste in `.env`
4. Enable **Privileged Gateway Intents**:
   - ✅ Server Members Intent
   - ✅ Message Content Intent
5. Go to **OAuth2 → URL Generator**:
   - Scopes: `bot`, `applications.commands`
   - Bot Permissions:
     - ✅ Manage Channels
     - ✅ Move Members
     - ✅ Manage Roles
     - ✅ Send Messages
     - ✅ Read Message History
     - ✅ View Channels
6. Copy the generated URL → open in browser → add bot to your server
7. Run `/setup` in your server to create the channels

---

## 📋 Commands Reference

| Command | Permission | Description |
|---|---|---|
| `/setup` | Manage Server | Creates 🎙️ Create Your Voice + 📋 #control-panel channels |
| `/help` | Anyone | Shows this guide inside Discord |
| `/rename <name>` | Room Owner | Rename your voice room |
| `/kick <user>` | Room Owner | Kick a user from your room |
| `/lock` | Room Owner | Lock room (invited users only) |
| `/unlock` | Room Owner | Open room to everyone |
| `/limit <0–99>` | Room Owner | Set max users (0 = unlimited) |
| `/claim` | Anyone | Take ownership of an abandoned room |
| `/info` | Anyone | Show current room details |
| `/report <message>` | Anyone | Send a help request to the bot owner |

---

## 🎛️ Control Panel Buttons

Buttons appear in **📋 #control-panel** when a room is created, auto-deleted when it closes.

| Button | Action |
|---|---|
| 🔒 Lock / 🔓 Unlock | Open or close your room to others |
| 👁️ Hide / 👀 Unhide | Make the channel invisible or visible |
| 🚫 Block | Ban a specific user from the room |
| ✅ Permit | Allow a specific user to join a locked room |
| ✏️ Rename | Change the room name |
| 👥 Limit | Set a user limit |
| 🎚️ Bitrate | Adjust audio quality |
| 🏠 Claim | Claim an ownerless room |
| 🔄 Transfer | Hand ownership to someone else |
| 🎤 Mute / 🔇 Unmute | Server-mute a user in the room |
| 📢 Priority Speaker | Grant priority speaking rights |

---

## ☁️ Deploy to Railway

### Step 1 — Push to GitHub

```bash
git init
git add .
git commit -m "Initial commit: Auto Voice Bot"
git branch -M main
git remote add origin https://github.com/yourusername/auto-voice-bot.git
git push -u origin main
```

### Step 2 — Create Railway Project

1. Go to [railway.app](https://railway.app) → **New Project**
2. Choose **Deploy from GitHub repo** → select your repo

### Step 3 — Add PostgreSQL

1. Inside your Railway project → **+ New** → **Database** → **PostgreSQL**
2. Railway will automatically set `DATABASE_URL` in your environment

### Step 4 — Set Environment Variables

In Railway → your service → **Variables** tab, add:

| Key | Value |
|---|---|
| `DISCORD_TOKEN` | Your Discord bot token |
| `NODE_ENV` | `production` |

> `DATABASE_URL` and `PORT` are set automatically by Railway.

### Step 5 — Deploy

Railway picks up `railway.toml` automatically. The build and start commands are pre-configured.

Deployment happens automatically on every `git push` to `main`.

### Step 6 — Run DB Setup (one-time)

In Railway → your service → **Shell** tab:

```bash
pnpm --filter @workspace/db run push
node lib/db/seed.mjs
```

---

## 🌐 Admin Panel on Railway

Add a **second service** to Railway for the admin panel:

1. **+ New** → **GitHub repo** (same repo)
2. Set the **Build Command**:
   ```
   npm install -g pnpm && pnpm install --frozen-lockfile && pnpm --filter @workspace/admin-panel run build
   ```
3. Set the **Start Command**:
   ```
   pnpm --filter @workspace/admin-panel run serve
   ```
4. Set environment variable: `VITE_API_URL` pointing to your API service URL

---

## 🔐 Security

- Passwords hashed with **bcrypt** (12 rounds)
- Sessions stored in PostgreSQL with **24-hour expiry**
- All `/api/admin/*` routes require a valid **Bearer token**
- No self-registration — admin accounts created via database only
- `.env` is in `.gitignore` — never committed

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Bot | discord.js v14 |
| API Server | Express v5 + TypeScript |
| Database | PostgreSQL + Drizzle ORM |
| Admin Panel | React 18 + Vite + shadcn/ui + TanStack Query |
| Auth | bcrypt + session tokens |
| Package Manager | pnpm workspaces (monorepo) |
| Deployment | Railway |

---

## 📄 License

MIT — free to use, modify, and distribute.
