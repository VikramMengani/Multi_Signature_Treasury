module multi_sig::emergency {
    use multi_sig::treasury;

    /// Freeze treasury in emergency
    public fun emergency_freeze(t: &mut treasury::Treasury) {
        treasury::freeze(t);
    }
}
