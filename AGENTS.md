# 3DP-Orderfront — Agent Instructions

## Setup

```bash
git submodule update --init --recursive
```

EventSpring (event store) is a git submodule. Without it, `3dp-orderfront-server` does not compile.

## Build & run

```bash
cd 3dp-orderfront-server
stack build
stack exec 3dp-orderfront-server-exe    # starts on :8080
stack test                              # currently a stub — no real tests yet
```

The `cabal` file is auto-generated from `package.yaml` via **hpack 0.37.0**. Never edit `*.cabal` directly.

The resolver is **lts-24.46** (GHC 9.10.3).

## Architecture

- **Framework:** Servant + Warp (REST API, WAI application)
- **Prelude:** Relude (`NoImplicitPrelude` is enabled — no implicit Prelude)
- **Cradle:** `hie.yaml` at root points to `3dp-orderfront-server/hie.yaml`

### Package layout

```
3dp-orderfront-server/
  app/Main.hs          → entry point, calls Lib.startApp
  src/Lib.hs           → current API: GET /api/hello (stub server)
  src/Api/Orders.hs    → Order/Comment types + OrderAPI type (handlers: undefined)
  src/Events.hs        → re-exports Events.Orders
  src/Events/Orders.hs → event domain types (OrderCreated, OrderUpdated, etc.)
  EventSpring/         → git submodule: event store library
  test/Spec.hs         → stub
```

Two independent Stack projects:
- Main: `stack.yaml` → resolver `lts-24.46`
- EventSpring: `EventSpring/stack.yaml` → resolver `lts-24.46`

### Incomplete code

`src/Api/Orders.hs` — `orderServer` is `undefined`. The `Lib.hs` server only serves `GET /api/hello`. The Orders API types and models are defined but not wired together.

## Formatting

HLS uses **stylish-haskell** (see `.hls.yaml`).

## Constraints

- `NoImplicitPrelude` is on for all modules — every file must import `Relude` (or Prelude explicitly).
- `-Wall` + multiple strict warnings in `ghc-options`.
- `DuplicateRecordFields` enabled — be careful with record field name collisions.
