# EVM Smart Contracts & DApps

A comprehensive collection of Solidity smart contracts and Web3 decentralized applications demonstrating core EVM patterns, state management, and full-stack integration.

## 🏗️ Architecture & Projects

* **`basics/`**
  Foundational Solidity concepts. Includes basic state variables (`HelloWorld.sol`) and dynamic memory/array manipulation (`Array.sol`).

* **`registry/`**
  A student record management system demonstrating `struct` and `mapping` storage, alongside blockchain event logging for off-chain indexing.

* **`voting-dapp/`**
  A decentralized polling mechanism utilizing dual hash maps (`mapping`) for vote tallying and strict duplicate-vote prevention logic.

* **`full-stack-dapp/`**
  Implementation of a foundational smart contract and deployment environment utilizing the Hardhat development framework.

* **`fullstack-hardhat-dapp/`**
  A complete, end-to-end decentralized application. Features a Hardhat development environment, automated deployment scripts in JavaScript, testing frameworks, and an HTML/JS frontend client connecting via ethers.js.

## ⚙️ Tech Stack
* **Smart Contracts:** Solidity `^0.8.0`
* **Development Environment:** Hardhat, Remix VM
* **Frontend:** HTML, Vanilla JS, Web3 Provider Integration
* **Package Management:** NPM

## 🚀 Getting Started

**For Pure Contracts (`basics`, `registry`, `voting-dapp`):**
1. Open [Remix IDE](https://remix.ethereum.org/).
2. Load the `.sol` files into your workspace.
3. Compile and deploy using the Remix VM.

**For the Hardhat DApps (`full-stack-dapp`, `fullstack-hardhat-dapp`):**
1. Navigate to the desired directory (e.g., `cd fullstack-hardhat-dapp`).
2. Install dependencies: `npm install`
3. Compile contracts: `npx hardhat compile`
4. Deploy locally: `npx hardhat run scripts/deploy.js`