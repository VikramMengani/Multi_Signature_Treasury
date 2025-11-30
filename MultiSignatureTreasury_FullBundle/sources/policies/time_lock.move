module multi_sig::time_lock_policy {
    /// Skeleton for Time-Lock Policy
    public fun compute_time_lock(base: u64, amount: u64, factor: u64): u64 {
        base + amount / factor
    }
}
