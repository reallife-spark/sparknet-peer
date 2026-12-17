---
title: sparknet peer-node — vault index
updated: 2026-10-18
---

# peer-node vault index

The peer role's knowledge vault, in the numbered layout. Every legacy category
name at the role root (`concepts/`, `references/`, `_raw/`, …) is a symlink
into these directories — one file, two names. The rules are in [[alpha-agent]];
the charter is `AGENTS.md` at the role root.

Links on this page are wikilinks so they resolve whether the page is opened as
`00_System/index.md` or through the root `index.md` shim.

## Directories

| Dir | Holds |
|---|---|
| `00_System/` | governance: [[alpha-agent]], [[user]], `schema.yaml`, `secrets-index.json`, this index, `log.md` |
| `01_Inbox/` | capture-first intake — read-only until accepted |
| `02_Daily/` | dated entries and per-session memory (`YYYY-MM-DD.md`) |
| `03_Sources/` | external material and raw captures — immutable |
| `04_Evergreen/` | permanent atomic notes refined from sources |
| `05_Knowledge/` | the compiled wiki: `concepts/`, `entities/`, `skills/`, `synthesis/` |
| `06_Projects/` | per-project knowledge |
| `07_Archives/` | snapshots and superseded material |

Role trees outside the vault: `manifests/`, `scripts/`, `services/`, `lib/`,
`systemd/`, `configs/`, `blockchain/`, `agents/`, `deployment/`, `docs/`,
`plans/`, `tests/`. They take no tracking blocks.

## Commands

| Command | Does |
|---|---|
| `make provenance-verify` | per-note outcome + exit code (0 clean, 1 invalid, 2 stale) |
| `make user-init` | fill `user.md` once: keypair, 0600 private key, `.user.lock` |
| `make provenance-append` | the only way to build a ledger block |
| `make precommit` | `--strict` verification for the hook |
| `make wiki-preflight` | prove the wiki skills resolve *this* vault |
| `make help` | the full list |

## Where to start

- Why this role exists: [[MISSION]]
- The design contract and first-deployment expectations: [[INTENT]]
- The operating context loaded by every AI surface: [[CONTEXT]]
- Charter and operator guide: [[AGENTS|AGENTS.md]], [[USER_MANUAL|USER_MANUAL.md]], [[GLOSSARY|Glossary]].
- Vault diagnosis and safe repair: [[docs/self-healing|self-healing]].
- Session memory: [[MEMORY.md|MEMORY]], then `02_Daily/<today>.md`.
- Work in flight: [[PLAN]] — its `current:` names the step.
- The rules: [[alpha-agent]].
- The contract (single source of truth): `contracts/tracking-schema.json`.

## Role docs

- Concepts: [[05_Knowledge/concepts/Plan_Permission_Execute|Plan / Permission / Execute]], [[05_Knowledge/concepts/User_Local_System_Identity|User local system identity]].
- Docs: [[docs/memory|Memory]], [[docs/node-authorization|Node authorization]], [[docs/qdrant-migration|Qdrant migration]], [[docs/role-transition|Role transition]], [[docs/self-healing|Self-healing]], [[docs/user-identity|User identity]], [[docs/wireguard|WireGuard]].
- Agents: [[docs/agents/domain|Domain docs]], [[docs/agents/issue-tracker|Issue tracker]], [[docs/agents/triage-labels|Triage labels]].
- Decisions: [[docs/adr/README|Peer ADRs]] ([[docs/adr/0001-local-markdown-issue-tracker|ADR 0001]]).
- Archive: [[docs/archive/architecture|Architecture]], [[docs/archive/guard-daemon|Guard daemon]], [[docs/archive/logging|Logging]], [[docs/archive/openwebui-plan-permission-execute|OpenWebUI plan/permission/execute]].
- Working trees: [[audit/README|Audit]], [[blockchain/README|Blockchain]], [[configs/ai-stack/README|AI stack]], [[configs/network/README|Network]], [[configs/openshell/README|OpenShell]], [[container/README|Container]], [[manifests/README|Manifests]], [[manifests/masterspike/vllm-system-prompt|vLLM system prompt]], [[scripts/README|Scripts]], [[security/ed25519-keys|Ed25519 keys]], [[security/key-management|Key management]].
- Plans: [[plans/archive/PEER_PLAN_FULL_2026-10-26|Peer plan archive (2026-10-26)]].
- Start template: `deployment/vault-template/` (kept outside link scanning because its placeholder pages share stems with the live vault).
