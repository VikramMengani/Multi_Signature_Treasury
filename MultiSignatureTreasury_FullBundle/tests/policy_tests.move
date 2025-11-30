module multi_sig::policy_tests {
    use sui::test;
    use multi_sig::amount_threshold;

    #[test]
    fun test_amount_threshold_policy() {
        let small = 1000;
        let medium = 10000;
        let small_t = 2;
        let medium_t = 3;
        let large_t = 4;

        let t1 = amount_threshold::threshold_for_amount(500, small, medium, small_t, medium_t, large_t);
        assert!(t1 == small_t, 0);

        let t2 = amount_threshold::threshold_for_amount(5000, small, medium, small_t, medium_t, large_t);
        assert!(t2 == medium_t, 1);

        let t3 = amount_threshold::threshold_for_amount(20000, small, medium, small_t, medium_t, large_t);
        assert!(t3 == large_t, 2);
    }
}
