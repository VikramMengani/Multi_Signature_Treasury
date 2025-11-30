# Core Workflows

## Treasury Creation

1. `treasury::create_treasury` validates signer list and thresholds.
2. Default `PolicyConfig` object is created by `policy_manager`.
3. `TreasuryCreated` event is emitted.

## Proposal Lifecycle

1. `proposal::create_proposal` is called with batch transactions, category, and metadata.
2. `policy_manager::validate_on_create` checks spending limits, whitelist, etc.
3. Proposal is locked until `time_lock_until`.
4. Signers approve using `proposal::sign_proposal`.
5. When threshold + time-lock met, `proposal::execute_proposal`:
   - re-validates through `policy_manager::validate_on_execute`
   - calls `treasury::execute_batch` for atomic execution.

## Emergency Withdrawal

1. Emergency signer calls `emergency::create_emergency_proposal`.
2. Higher threshold and optional shorter time-lock enforced.
3. On execution, treasury can be frozen or funds withdrawn with an emergency flag.
4. Cooldown period is started.
