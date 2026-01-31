# Scripts

All scripts are `.bat` files — double-click to run on any Windows machine.

Paths are configured in **config.bat**. Edit that file if Java, Maven, or Tomcat are installed in different locations.

## Quick Start

```
1. deploy.bat      (builds WAR + copies to Tomcat)
2. start.bat       (starts Tomcat, shows local + network URLs)
3. Open browser    → http://localhost:8080/sample_exam/
```

## Scripts

| Script | What it does |
|--------|-------------|
| `config.bat` | Central config — Java, Maven, Tomcat paths. Edit this first on a new machine. |
| `build.bat` | Compiles and packages the WAR (`mvn clean package`). Does not deploy. |
| `deploy.bat` | Builds + copies WAR to Tomcat webapps. If Tomcat is running, it auto-redeploys. |
| `start.bat` | Starts Tomcat. Shows local and LAN URLs. |
| `stop.bat` | Stops Tomcat. |
| `restart.bat` | Stop → Build → Deploy → Start. Use after code changes. |
| `status.bat` | Shows if Tomcat is running, app is deployed, and prints access URLs. |
| `logs.bat` | Shows today's Tomcat log. |

## LAN Access (Multiple PCs)

Tomcat listens on all network interfaces by default. Any PC on the same network can access the app.

**On the server machine**, run `start.bat` — it prints both URLs:
```
Local:    http://localhost:8080/sample_exam/
Network:  http://192.168.x.x:8080/sample_exam/
```

**On other PCs**, open the Network URL in a browser.

If other PCs can't connect:
1. Check Windows Firewall — allow inbound TCP port 8080
2. Both machines must be on the same network/subnet
3. Run `status.bat` on the server to confirm Tomcat is running

## Firewall (if needed)

Run this once as Administrator to allow port 8080 through Windows Firewall:
```
netsh advfirewall firewall add rule name="Tomcat 8080" dir=in action=allow protocol=TCP localport=8080
```

## Prerequisites

| Tool | Version | Install |
|------|---------|---------|
| JDK | 17 or 21 | adoptium.net |
| Maven | 3.9+ | maven.apache.org |
| Tomcat | 9.0.x | tomcat.apache.org |
| PostgreSQL | 15+ | postgresql.org |

Database `online_exam` must exist in PostgreSQL. Connection config is in `src/main/resources/hibernate.cfg.xml`.

## Deploying on a Different Machine

1. Install JDK, Maven, Tomcat, PostgreSQL
2. Create database: `CREATE DATABASE online_exam;`
3. Edit `scripts/config.bat` — update paths
4. Edit `src/main/resources/hibernate.cfg.xml` — update DB host/password
5. Run `deploy.bat` then `start.bat`
