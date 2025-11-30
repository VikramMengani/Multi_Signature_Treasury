# Deployment Guide

## Prerequisites

- Sui CLI installed and configured for testnet
- Funded address for gas

## Steps

1. Clone or unpack this project.
2. Build and test:

```bash
sui move build
sui move test
```

3. Publish:

```bash
sui client publish --gas-budget 200000000
```

4. Note the published package ID and replace `{{PACKAGE_ID}}` in `cli/example_commands.md`.
