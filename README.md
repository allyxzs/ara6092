# Walking & Cycling Mobility Organizer · ARA 6092

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6092/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6092/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Walking & Cycling Mobility Organizer logo">

**Walking route planner for the neighborhood.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Walking route planner for the neighborhood. The demo is offline and deterministic: same input, same output, every time.

- The shortest route is rarely the kindest: shade, benches and a bakery halfway turn a chore into a walk you repeat.
- Plan the return trip too: the street that feels fine at noon can be dark and empty at nine at night.
- Give every route a plan B for rain: which arcade, gallery or bus stop keeps you dry without a big detour.
- Everything stays on this device: export a local JSON backup you control; your routes and routines never leave this machine.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:60920> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Walking routes to plan** = `28.0`
- **Routes already planned** = `9.0`
- **Routes planned per week** = `2.0`
- **Weeks of planning** = `8.0`

Outputs:

- **Still to plan**: `19.0`
- **Needed per week**: `2.38`
- **Projected planned**: `25.0`
- **Progress so far (%)**: `32.14`

```console
$ ./bin/ara6092 demo
Walking & Cycling Mobility Organizer
{"agent":"ara6092","name":"Walking & Cycling Mobility Organizer","inputs":[28.0,9.0,2.0,8.0],"result":[19.0,2.38,25.0,32.14]}
$ ./bin/ara6092 calculate 28.0 9.0 2.0 8.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6092","port":60920}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your neighbors, home and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device; no data about neighbors or your home is sent anywhere. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. Health and emergencies are educational only: in an emergency, call the emergency services. Plan the return trip too: the street that feels fine at noon can be dark and empty at nine at night.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
