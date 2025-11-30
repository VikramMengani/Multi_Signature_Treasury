module multi_sig::emergency_tests {
    use sui::test;
    use multi_sig::treasury;
    use multi_sig::emergency;
    use std::string::String;

    #[test]
    fun test_emergency_freeze() {
        let ctx = test::new_tx_context();
        let name = String::utf8(b"T");
        let signers = vector[address(@0x1)];
        let emergency_signers = signers;
        let mut t = treasury::create_treasury(name, signers, 1, 2, emergency_signers, &mut ctx);
        emergency::emergency_freeze(&mut t);
        // In a full implementation, you would assert on t.frozen
    }
}
