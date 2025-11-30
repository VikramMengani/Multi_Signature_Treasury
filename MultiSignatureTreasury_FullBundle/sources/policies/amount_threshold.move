module multi_sig::amount_threshold {
    /// Skeleton for Amount Threshold Policy
    public fun threshold_for_amount(
        amount: u64,
        small_limit: u64,
        medium_limit: u64,
        small_t: u8,
        medium_t: u8,
        large_t: u8
    ): u8 {
        if (amount < small_limit) {
            small_t
        } else if (amount < medium_limit) {
            medium_t
        } else {
            large_t
        }
    }
}
