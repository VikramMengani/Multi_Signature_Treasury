module multi_sig::proposal {
    use sui::object::{UID, self};
    use sui::tx_context::TxContext;
    use std::string::String;
    use multi_sig::types;
    use multi_sig::treasury;

    struct ProposalTx has copy, drop, store {
        recipient: address,
        amount: u64,
        category: u8,
    }

    struct Proposal has key {
        id: UID,
        treasury_id: address,
        creator: address,
        created_at: u64,
        time_lock_until: u64,
        status: u8,
        required_threshold: u8,
        signers_approved: vector<address>,
        txs: vector<ProposalTx>,
        is_emergency: bool,
    }

    public entry fun create_proposal(
        treasury_id: &mut treasury::Treasury,
        creator: address,
        txs: vector<ProposalTx>,
        required_threshold: u8,
        time_lock_until: u64,
        is_emergency: bool,
        ctx: &mut TxContext
    ): Proposal {
        assert!(treasury::is_signer(treasury_id, &creator), 100);
        assert!(vector::length(&txs) > 0, 101);
        assert!(vector::length(&txs) <= 50, 102);
        Proposal {
            id: object::new(ctx),
            treasury_id: object::id(treasury_id),
            creator,
            created_at: tx_context::epoch(ctx),
            time_lock_until,
            status: types::STATUS_PENDING,
            required_threshold,
            signers_approved: vector::empty<address>(),
            txs,
            is_emergency,
        }
    }

    public entry fun sign_proposal(p: &mut Proposal, signer: address, t: &treasury::Treasury) {
        assert!(treasury::is_signer(t, &signer), 200);
        let i = 0;
        let len = vector::length(&p.signers_approved);
        while (i < len) {
            let s = vector::borrow(&p.signers_approved, i);
            assert!(*s != signer, 201);
            i = i + 1;
        };
        vector::push_back(&mut p.signers_approved, signer);
    }
}
