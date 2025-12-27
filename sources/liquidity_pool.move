module agri_insurance::liquidity_pool {
    use aptos_framework::coin::{Self, Coin};
    use std::signer::address_of;

    /// Error codes
    const E_INSUFFICIENT_BALANCE: u64 = 1;
    const E_NOT_AUTHORIZED: u64 = 2;

    /// Resource holding the liquidity pool funds
    struct LiquidityPool<phantom CoinType> has key {
        coins: Coin<CoinType>,
    }

    /// Initialize the liquidity pool
    public entry fun initialize_pool<CoinType>(admin: &signer) {
        let pool = LiquidityPool<CoinType> {
            coins: coin::zero<CoinType>(),
        };
        move_to(admin, pool);
    }

    /// Deposit funds into the pool (e.g. premiums)
    public fun deposit<CoinType>(account: &signer, amount: u64) acquires LiquidityPool {
        let pool_owner = @agri_insurance; // Presume the module owner holds the resource for simplicity
        let coins = coin::withdraw<CoinType>(account, amount);
        let pool = borrow_global_mut<LiquidityPool<CoinType>>(pool_owner);
        coin::merge(&mut pool.coins, coins);
    }

    /// Payout from the pool. Only accessible by authorized modules (friend or check)
    /// In this simple version, we just let the admin (module owner) withdraw to pay out.
    public fun payout<CoinType>(
        admin: &signer, 
        recipient: address, 
        amount: u64
    ) acquires LiquidityPool {
        let pool_owner = address_of(admin);
        // Ensure only admin called this
        assert!(pool_owner == @agri_insurance, E_NOT_AUTHORIZED);
        
        let pool = borrow_global_mut<LiquidityPool<CoinType>>(pool_owner);
        assert!(coin::value(&pool.coins) >= amount, E_INSUFFICIENT_BALANCE);

        let payout_coins = coin::extract(&mut pool.coins, amount);
        coin::deposit(recipient, payout_coins);
    }
}
