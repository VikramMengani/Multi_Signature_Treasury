# Example Sui CLI Commands

Replace `{{PACKAGE_ID}}` with your published package ID.

## Create Treasury

```bash
sui client call   --package {{PACKAGE_ID}}   --module treasury   --function create_treasury   --args '"Core Treasury"'         '[@0xSIGNER1,@0xSIGNER2]'         2         3         '[@0xSIGNER1,@0xSIGNER2]'   --gas-budget 200000000
```

## TODO

- Add commands for creating proposals, signing and executing them once you know object IDs.
