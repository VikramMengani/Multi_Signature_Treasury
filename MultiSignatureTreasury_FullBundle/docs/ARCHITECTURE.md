# Architecture Overview

## Modules

- `multi_sig::treasury`
- `multi_sig::proposal`
- `multi_sig::policy_manager`
- `multi_sig::emergency`
- `multi_sig::types`
- `multi_sig::spending_limit`
- `multi_sig::whitelist`
- `multi_sig::category`
- `multi_sig::time_lock_policy`
- `multi_sig::amount_threshold`
- `multi_sig::approval`

## High Level Flow

1. DAO admin calls `create_treasury` to initialize a treasury with signers and thresholds.
2. Signers create proposals via `proposal::create_proposal` with batched transactions.
3. Policies are enforced via `policy_manager::validate_on_create` and `validate_on_execute`.
4. Once time-lock and threshold are satisfied, anyone can call `proposal::execute_proposal`.
5. Emergency flows are handled in `emergency` with higher thresholds and cooldowns.
