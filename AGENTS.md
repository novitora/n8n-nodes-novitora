# AGENTS.md

`novitora/n8n-nodes-novitora`: the npm package `@novitora/n8n-nodes-novitora`, Novitora's community node for n8n.

## Commands

- `npm ci --ignore-scripts`, `npm run lint`, `npm test`, `npm run build`: what the checks run.
- `npm run dev`: n8n in Docker with this node in it.
- `actionlint`, `shellcheck scripts/*.sh` and `zizmor --offline .` after a change to a workflow or a script.

## Rules

- [CONTRIBUTING.md](CONTRIBUTING.md) says how a release works and which rules of n8n hold here.
- The package name and the inner names of nodes, operations and fields never change once released: people's workflows are saved with them.
- `main` changes only by pull request with the check `CI` green, and only by squash merge.
- Tests call only a local address and use made-up keys. No API key, token or customer's file in the repository, a test or a log.
- Names and texts of the operations come from `shared/actions.json` in [novitora/integrations](https://github.com/novitora/integrations/tree/main/shared), the logos too.
- Actions are pinned to a full commit, with the version as a comment. Only GitHub's own actions are used here.
- Everything here is public: plain words, no internal notes, no names of people.

## Ownership

Published by Uptraff Ltd (https://novitora.com). The licence covers this code and its documentation, not the Novitora service, its API, name or logos: [NOTICE](NOTICE).
