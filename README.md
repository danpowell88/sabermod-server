# sabermod-server

Docker image for a Star Wars Jedi Knight II: Jedi Outcast server running [SaberMod](https://github.com/aufau/SaberMod) (GPL-2.0, built from source at tag `3.0-rcE`) on [JK2MV](https://github.com/mvdevs/jk2mv), layered on [danpowell88/jk2mv-server](https://github.com/danpowell88/jk2mv-server).

**No game data is included.** Mount your Jedi Outcast `GameData/base` folder read-only at `/gamedata/base` (as for jk2mv-server).

- SaberMod needs **1.04** clients. Players without SaberMod download its client pk3 (~0.6 MB) automatically when joining (`sv_allowdownload 1`).
- On every start the game module, client pk3, `reset.cfg` and `modes/` are copied from the image to `/jk2/SaberMod`; `server.cfg` is created there only if missing (default mode from `MODE`).
- Runs as an unprivileged user and needs no capabilities; use `--read-only --tmpfs /tmp:exec`.

```sh
docker run -d --name sabermod -p 28070:28070/udp \
  -v /path/to/JediOutcast/GameData/base:/gamedata/base:ro -v /path/to/sabermod-data:/jk2 \
  --read-only --tmpfs /tmp:exec --cap-drop=ALL --security-opt=no-new-privileges:true \
  -e HOSTNAME="My SaberMod duel" ghcr.io/danpowell88/sabermod-server:latest
```

| Variable | Default | Purpose |
|---|---|---|
| `MODE` | `Saber Only/Duel` | Default SaberMod mode (any file under `modes/`, e.g. `Saber Only/Free For All`, `Saber Only/ESL Duel`, `Full Force/...`) |
| `START_MAP` | `duel_temple` | First map |
| `HOSTNAME`, `PORT`, `MAXCLIENTS`, `EXTRA_ARGS` | | As in jk2mv-server |
