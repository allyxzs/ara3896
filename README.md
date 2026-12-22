# Emergency Plan Builder · ARA 3896

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Emergency Plan Builder logo">

**Planner of accessible emergency adaptations with steps, estimated costs and priorities.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Planner of accessible emergency adaptations with steps, estimated costs and priorities. The demo is offline and deterministic: same input, same output, every time.

- Sequence adaptations so each step unlocks the next for the people affected.
- Costs here are your estimates: get real quotes before committing a budget.
- Priority steps are the ones that remove complete blockers, not the easiest ones.
- Revisit the plan with the people who use the adaptation, not only about them.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:38960> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Adaptation steps planned** = `38.0`
- **Weeks available** = `8.0`
- **Estimated cost per step** = `275.0`
- **Priority steps first** = `6.0`

Outputs:

- **Total estimated cost**: `10450.0`
- **Steps per week**: `4.75`
- **Priority share (%)**: `15.79`
- **Days in the plan**: `56.0`

```console
$ ./bin/ara3896 demo
Emergency Plan Builder
{"agent": "ara3896", "name": "Emergency Plan Builder", "inputs": [38.0, 8.0, 275.0, 6.0], "result": [10450.0, 4.75, 15.79, 56.0]}
$ ./bin/ara3896 calculate 38.0 8.0 275.0 6.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3896","port":38960}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

Planning and practice aid, not a professional accessibility audit and not health advice: every number is one you type, the demo is deterministic offline, and no assistive technology, screen reader, captioning or sign-language service runs inside this agent. Real accessibility is verified with disabled people using their own technology; legal duties (for example WCAG conformance claims or local accessibility law) need qualified professionals and official sources.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (38xx · Accessibility, Inclusion & Independent Living).
