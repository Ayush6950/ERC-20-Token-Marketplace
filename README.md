# ERC-20 Token Marketplace

A decentralized marketplace where users can buy and sell ERC-20 tokens.
The project demonstrates a **full-stack Web3 application** with smart contracts, a backend listener, and a React frontend.

---

## Features

* Create and manage ERC-20 tokens
* Buy and sell tokens through a marketplace
* Smart contract powered transactions
* Wallet connection using MetaMask
* Event listener backend to track transactions
* Modern frontend UI built with React and TailwindCSS

---

## 🛠 Tech Stack

**Blockchain**

* Solidity
* Foundry / Hardhat
* Ethereum

**Frontend**

* React
* Vite
* TailwindCSS
* Ethers.js

**Backend**

* Node.js
* PostgreSQL
* WebSocket event listeners

---

## 📂 Project Structure

```
ERC-20-Token-Marketplace
│
├── Contracts     # Solidity smart contracts
├── Backend       # Node.js backend + database
├── Frontend      # React + Tailwind UI
└── README.md
```

---

## ⚙️ Installation

Clone the repository:

```
git clone https://github.com/Ayush6950/ERC-20-Token-Marketplace.git
cd ERC-20-Token-Marketplace
```

---

### Install frontend

```
cd Frontend
npm install
npm run dev
```

---

### Install backend

```
cd Backend
npm install
node listener.js
```

---

## Smart Contract Deployment

Compile and deploy the contracts using your preferred framework (Foundry or Hardhat).

Example:

```
forge build
forge script script/Deploy.s.sol --broadcast
```

---

##  Screenshots

(Add screenshots of your UI here)

---

## 🎯 Future Improvements

* Add NFT marketplace support
* Implement user authentication
* Improve UI/UX
* Add transaction history dashboard

---

##  Author

Ayush Malviya
Aspiring Full-Stack Blockchain Developer

GitHub: https://github.com/Ayush6950
