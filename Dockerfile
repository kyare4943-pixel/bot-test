FROM node:20-slim

# Install pnpm globally
RUN npm install -g pnpm@9

WORKDIR /app

# ── Copy manifests first (better layer caching) ────────────────────────────────
COPY package.json pnpm-workspace.yaml pnpm-lock.yaml ./

# Copy all package.json files so pnpm can resolve the workspace graph
COPY lib/db/package.json ./lib/db/
COPY artifacts/api-server/package.json ./artifacts/api-server/
COPY artifacts/admin-panel/package.json ./artifacts/admin-panel/

# ── Install all workspace dependencies ────────────────────────────────────────
RUN pnpm install --no-frozen-lockfile

# ── Copy full source ───────────────────────────────────────────────────────────
COPY . .

# ── Build the API server (bot + Express) ──────────────────────────────────────
RUN pnpm --filter @workspace/api-server run build

# ── Build the admin panel ─────────────────────────────────────────────────────
RUN pnpm --filter @workspace/admin-panel run build

EXPOSE 8080

CMD ["node", "--enable-source-maps", "/app/artifacts/api-server/dist/index.mjs"]
