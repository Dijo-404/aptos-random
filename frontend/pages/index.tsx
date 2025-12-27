import React, { useState } from 'react';
import { AptosWalletAdapterProvider, useWallet } from '@aptos-labs/wallet-adapter-react';
import { PetraWallet } from "petra-plugin-wallet-adapter";
import { PontemWallet } from "pontem-wallet-adapter-plugin";

const wallets = [new PetraWallet(), new PontemWallet()];

function App() {
  const { connect, account, connected, disconnect, wallets: supportedWallets } = useWallet();
  const [loading, setLoading] = useState(false);

  return (
    <div style={{ padding: '20px', fontFamily: 'Arial, sans-serif' }}>
      <header style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <h1>AgriShield (Aptos)</h1>
        <div>
          {connected ? (
            <button onClick={disconnect}>Disconnect {account?.address?.toString().slice(0,6)}...</button>
          ) : (
            <div>
              {supportedWallets.map((wallet) => (
                <button 
                  key={wallet.name} 
                  onClick={() => connect(wallet.name)}
                  style={{ marginRight: '10px' }}
                >
                  Connect {wallet.name}
                </button>
              ))}
            </div>
          )}
        </div>
      </header>
      
      <main style={{ marginTop: '50px' }}>
        <h2>Parametric Insurance on Aptos</h2>
        <p>Ultra-fast micro-insurance payments.</p>
        
        <div style={{ marginTop: '30px', border: '1px solid #ccc', padding: '20px', borderRadius: '8px' }}>
            <h3>Get a Quote</h3>
            <p>Your Location: Determining...</p>
            <button style={{ padding: '10px 20px', cursor: 'pointer' }} onClick={() => alert("Calculating risk via Python backend...")}>
                Check Risk
            </button>
            <br/><br/>
            <button 
              disabled={!connected} 
              style={{ padding: '10px 20px', backgroundColor: connected ? '#4CAF50' : '#ccc', color: 'white', border: 'none' }}
              onClick={() => alert("Move contract interaction placeholder")}
            >
                Purchase Policy (10 APT)
            </button>
        </div>
      </main>
    </div>
  );
}

// Wrap with Provider
export default function Home() {
  return (
    <AptosWalletAdapterProvider plugins={wallets} autoConnect={true}>
      <App />
    </AptosWalletAdapterProvider>
  );
}
