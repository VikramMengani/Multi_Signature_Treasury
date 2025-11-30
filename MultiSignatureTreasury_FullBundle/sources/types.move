module multi_sig::types {
    use std::string::String;

    /// Spending categories
    /// 0 = Operations, 1 = Marketing, 2 = Development, etc.
    struct Category has copy, drop, store {
        id: u8,
        name: String,
    }

    /// Status of a proposal
    const STATUS_PENDING: u8 = 0;
    const STATUS_EXECUTED: u8 = 1;
    const STATUS_CANCELLED: u8 = 2;

    /// Simple event for executed proposals
    struct ProposalExecutedEvent has copy, drop, store {
        treasury_id: address,
        proposal_id: address,
    }
}
