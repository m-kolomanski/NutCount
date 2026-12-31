---
name: run-app
description: How to install, check and start NutCount, including without a display. Use to verify a change in the running app.
---
# Running NutCount

The scripts are defined in `package.json`; read it first, since this list depends on the initial setup tasks.

- Install: `npm ci`
- Checks: `npm run lint`, `npm test`, `npm run build`
- Development: `npm run dev:electron`
- Without a display: prefix the command with `xvfb-run -a`

Always use a temporary data directory, never real user data. If `better-sqlite3` reports a wrong `NODE_MODULE_VERSION`, rebuild it for the runtime in use: Electron and Node need different builds.

Stop only the processes you started.
