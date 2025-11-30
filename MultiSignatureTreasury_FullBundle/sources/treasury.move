module multi_sig::treasury {
    use sui::object::{UID};
    use sui::tx_context::TxContext;
    use sui::event;
    use sui::balance;
    use sui::coin;
    use sui::table::{Self, Table};
    use std::string::String;

    /// Core Treasury object
    struct Treasury has key {
        id: UID,
        name: String,
        signers: vector<address>,
        threshold_normal: u8,
        threshold_emergency: u8,
        emergency_signers: vector<address>,
        frozen: bool,
        // Simplified: total SUI balance tracking
        sui_spent_by_category: Table<u8, u64>,
    }

    public fun is_signer(t: &Treasury, addr: &address): bool {
        let i = 0;
        let len = vector::length(&t.signers);
        while (i < len) {
            let s = vector::borrow(&t.signers, i);
            if (*s == *addr) {
                return true
            };
            i = i + 1;
        };
        false
    }

    /// Create a new Treasury
    public entry fun create_treasury(
        name: String,
        signers: vector<address>,
        threshold_normal: u8,
        threshold_emergency: u8,
        emergency_signers: vector<address>,
        ctx: &mut TxContext
    ): Treasury {
        assert!(vector::length(&signers) > 0, 1);
        assert!(threshold_normal > 0, 2);
        assert!(threshold_normal <= vector::length(&signers), 3);
        assert!(threshold_emergency > threshold_normal, 4);
        let table = Table::new<u8, u64>(ctx);
        Treasury {
            id: object::new(ctx),
            name,
            signers,
            threshold_normal,
            threshold_emergency,
            emergency_signers,
            frozen: false,
            sui_spent_by_category: table,
        }
    }

    /// Freeze the treasury (emergency only)
    public fun freeze(t: &mut Treasury) {
        t.frozen = true;
    }

    /// Unfreeze the treasury (admin only in real system)
    public fun unfreeze(t: &mut Treasury) {
        t.frozen = false;
    }
}
