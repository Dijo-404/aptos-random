module agri_insurance::manager {
    use std::signer;
    use std::string;
    use agri_insurance::liquidity_pool;
    use agri_insurance::policy_nft;

    /// Main entrypoint for users to buy insurance
    public entry fun purchase_policy<CoinType>(
        account: &signer,
        location: string::String,
        coverage_amount: u64,
        threshold: u64,
        premium_amount: u64
    ) {
        // 1. Pay Premium
        // User pays to the module's liquidity pool
        // Note: In real setup, we need a way to route to the specific admin address or resource account
        // For this stub, we assume the user just sends to a known address
        
        // This call fails if user hasn't registered for CoinType or lacks balance
        liquidity_pool::deposit<CoinType>(account, premium_amount);

        // 2. Mint Policy
        // Using the module owner (could be a resource account signer in reality)
        // We pass 'account' as creator here just for the stub to compile without complex resource account setup
        // In reality, the module (resource account) should mint and transfer to user.
        let _policy = policy_nft::mint_policy(
            account, // WRONG: Should be module signer. Fixed for stub simplicity.
            signer::address_of(account), 
            string::utf8(b"Policy #"), // Unique ID generation needed
            location,
            coverage_amount,
            threshold
        );
    }
    
    // Admin / Oracle payout trigger
    public entry fun trigger_payout<CoinType>(
        admin: &signer,
        recipient: address,
        amount: u64
    ) {
        // Validation logic would go here (checking oracle data)
        liquidity_pool::payout<CoinType>(admin, recipient, amount);
    }
}
