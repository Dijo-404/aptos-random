# AgriShield: Decentralized Parametric Micro-Insurance

## Overview

![Successful Deployment on Aptos Devnet](deployment_proof.png)

AgriShield is a decentralized parametric insurance platform built on the Aptos blockchain. It provides automated, data-driven drought insurance for farmers in developing regions. By leveraging smart contracts and oracle networks, the platform ensures instant, transparent payouts without the need for manual claims processing.

## Architecture

The system is composed of three main layers:

1.  **Blockchain Layer (Aptos Move)**

    - **Manager Module**: Orchestrates policy purchasing and claim payouts.
    - **Liquidity Pool**: Holds premium liquidity in stablecoins (USDC) and executes payout transfers.
    - **Policy NFT**: Represents active insurance policies as Aptos Token Objects, storing metadata such as location and coverage thresholds.

2.  **Frontend Interface (Next.js)**

    - Mobile-first web application optimized for low-bandwidth environments.
    - Integrates with Aptos wallets (Petra, Pontem) for seamless transactions.
    - Provides a dashboard for policy management and risk assessment.

3.  **Off-Chain Services**
    - **Risk Engine**: Python-based service that analyzes historical weather data to calculate actuarial fair premiums.
    - **Oracle Integration**: Fetches real-time weather data to trigger smart contract payouts automatically.

## Project Structure

```
.
├── sources/               # Aptos Move smart contract modules
│   ├── insurance_manager.move
│   ├── liquidity_pool.move
│   └── policy_nft.move
├── frontend/              # Next.js web application
│   ├── pages/
│   └── package.json
├── backend/               # Python risk analysis services
│   └── risk_engine.py
├── Move.toml              # Aptos package configuration
└── README.md              # Project documentation
```

## Prerequisites

- **Aptos CLI**: For compiling and interacting with the Move modules.
- **Node.js (v18+)**: For running the frontend application.
- **Python (v3.9+)**: For running the backend risk engine.

## Installation

### 1. Smart Contracts

Navigate to the root directory and compile the Move modules:

```bash
aptos move compile
```

### 2. Frontend

Navigate to the frontend directory and install dependencies:

```bash
cd frontend
npm install
```

### 3. Backend

Navigate to the backend directory:

```bash
cd backend
# Recommended: Create a virtual environment
python3 -m venv venv
source venv/bin/activate
# Install requirements (if any)
```

## Usage

### Running the Frontend

Start the development server:

```bash
cd frontend
npm run dev
```

Access the application at `http://localhost:3000`.

### Deploying Contracts

To deploy the modules to the Aptos blockchain (devnet/testnet):

```bash
aptos move deploy --named-addresses agri_insurance=default
```

### Calculating Premiums

Run the risk engine stub to simulate premium calculation:

```bash
python backend/risk_engine.py
```

## License

This project is licensed under the MIT License.
