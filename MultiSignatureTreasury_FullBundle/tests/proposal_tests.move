module multi_sig::proposal_tests {
    use sui::test;
    use std::string::String;
    use multi_sig::treasury;
    use multi_sig::proposal;

    #[test]
    fun test_create_proposal_single_tx() {
        let ctx = test::new_tx_context();
        let name = String::utf8(b"T");
        let signers = vector[address(@0x1)];
        let emergency_signers = signers;
        let mut t = treasury::create_treasury(name, signers, 1, 2, emergency_signers, &mut ctx);

        let tx = proposal::ProposalTx {
            recipient: @0x2,
            amount: 100,
            category: 0,
        };
        let txs = vector[tx];
        let p = proposal::create_proposal(&mut t, @0x1, txs, 1, 0, false, &mut ctx);
        // status is pending by default
        assert!(p.status == multi_sig::types::STATUS_PENDING, 0);
    }
}
