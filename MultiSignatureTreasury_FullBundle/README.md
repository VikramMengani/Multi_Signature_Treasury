# Multi-Signature Treasury on Sui

This project implements a modular, policy-driven multi-signature treasury system on Sui.

## Modules

- `treasury` – Core treasury storage & execution
- `proposal` – Proposal lifecycle (create → sign → execute → cancel)
- `policy_manager` – Policy orchestration & validation
- `policies/*` – Individual policies (limits, whitelist, etc.)
- `emergency` – Emergency withdrawal & freeze flow

## How to Use

1. Install Sui CLI and configure your environment.
2. Build the package:

```bash
sui move build
```

3. Test the package:

```bash
sui move test
```

4. Publish to testnet:

```bash
sui client publish --gas-budget 200000000
```

Then use the generated package ID with the example CLI commands in `cli/example_commands.md`.
