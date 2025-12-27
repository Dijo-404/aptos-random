module agri_insurance::policy_nft {
    use std::string::String;
    use aptos_framework::object::{Self, Object};
    use aptos_token_objects::token;

    /// The Policy token data
    struct PolicyContent has key {
        location: String,
        coverage_amount: u64,
        rainfall_threshold: u64,
        is_active: bool,
    }

    /// Create a new policy as a Token Object
    public fun mint_policy(
        creator: &signer,
        to: address,
        name: String,
        location: String,
        coverage: u64,
        threshold: u64
    ): Object<PolicyContent> {
        // Create a named collection if not exists, for simplicity we skip collection creation check
        // Assuming collection "AgriPolicies" exists.
        
        let constructor_ref = token::create_named_token(
            creator,
            std::string::utf8(b"AgriPolicies"),
            std::string::utf8(b"Policy Description"), // In real app, unique
            name, 
            std::option::none(), 
            std::string::utf8(b"")
        );

        let object_signer = object::generate_signer(&constructor_ref);
        let _transfer_ref = object::generate_transfer_ref(&constructor_ref);

        move_to(&object_signer, PolicyContent {
            location,
            coverage_amount: coverage,
            rainfall_threshold: threshold,
            is_active: true
        });

        let token_object = object::object_from_constructor_ref<PolicyContent>(&constructor_ref);
        object::transfer(creator, token_object, to); // Transfer to buyer

        token_object
    }

    // Helper to read policy data (simplified)
    #[view]
    public fun get_policy_data(policy_obj: Object<PolicyContent>): (String, u64, u64, bool) acquires PolicyContent {
        let policy = borrow_global<PolicyContent>(object::object_address(&policy_obj));
        (policy.location, policy.coverage_amount, policy.rainfall_threshold, policy.is_active)
    }
}
