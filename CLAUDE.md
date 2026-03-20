# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Test Commands

```bash
# Build
swift build

# Run all tests
swift test

# Run a single test
swift test --filter <TestName>

# Release build
swift build -c release
```

## Project Overview

`NotifyContext` is a **Support Domain** within the Mendesky backend. Its sole responsibility is integrating with External Notification Systems (currently Email; extensible to SMS, Push, etc.).

**Key characteristics:**
- Receives Commands from other Bounded Contexts — does **not** publish Domain Events back out
- **No Aggregates** — there are no invariants or consistency boundary requirements
- Core value lies in **clean Port boundaries** and a **business-semantic Template model**

## Architecture Conventions

Because this context has no Aggregates or Event Sourcing, the relevant patterns are:

- **Use Cases**: Implement the `UseCase` protocol. All entry points are Command-style (fire-and-forget dispatch to external systems).
- **Ports**: Define abstract interfaces (protocols) for each notification channel (e.g., `EmailPort`). Adapters are injected at composition root.
- **Templates**: Model notification templates with explicit business semantics — each template type should be a named Swift type, not a stringly-typed generic.
- **No Repositories / No event.yaml / No KurrentDB** for this context.

Use the available skills for development rules:
- `/usecase-dev-guide` — UseCase implementation
- `/http-api-dev-guide` — OpenAPI + Hummingbird HTTP layer (if an HTTP entry point is needed)

## Testing

Tests use the **Swift Testing** framework (`import Testing`, `@Test` macro) — not XCTest.
