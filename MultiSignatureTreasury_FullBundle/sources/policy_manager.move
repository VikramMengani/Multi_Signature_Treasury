module multi_sig::policy_manager {
    use sui::tx_context::TxContext;

    /// Placeholder PolicyConfig
    struct PolicyConfig has key {
        id: sui::object::UID,
    }

    public fun validate_on_create(): bool {
        // TODO: call individual policy validators
        true
    }

    public fun validate_on_execute(): bool {
        // TODO: call individual policy validators
        true
    }
}
