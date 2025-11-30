module multi_sig::treasury_tests {
    use sui::test;
    use multi_sig::treasury;
    use std::string::String;

    #[test]
    fun test_create_treasury_basic() {
        let ctx = test::new_tx_context();
        let name = String::utf8(b"Test Treasury");
        let signers = vector[address(@0x1)];
        let emergency_signers = signers;
        let t = treasury::create_treasury(name, signers, 1, 2, emergency_signers, &mut ctx);
        // basic sanity
        assert!(treasury::is_signer(&t, &@0x1), 0);
    }
}
