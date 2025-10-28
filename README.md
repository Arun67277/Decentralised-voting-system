# 🗳️ Decentralised Voting System

## 📖 Project Description
The **Decentralised Voting System** is a blockchain-based voting application built with Solidity.  
It allows users to securely vote on proposals without relying on a central authority.  
Each vote is immutable and publicly verifiable on the blockchain.

---

## 🎯 Project Vision
To create a **transparent, tamper-proof, and trustless** voting mechanism that empowers communities, organizations, and DAOs to make democratic decisions securely on the blockchain.

---

## 🚀 Key Features
- **Proposal Creation** – The contract owner can create new proposals for voting.
- **Secure Voting** – Each user can vote only once per proposal.
- **Transparency** – All votes are recorded on-chain and publicly verifiable.
- **Automatic Result Calculation** – The contract provides the current winning proposal.

---

## 🧩 Smart Contract Functions
1. `createProposal(string memory _description)` – Allows the owner to create a new proposal.  
2. `vote(uint256 _proposalId)` – Lets any user vote once per proposal.  
3. `getWinningProposal()` – Returns the current leading proposal and its vote count.

---

## 🛠️ Tech Stack
- Solidity ^0.8.20  
- Ethereum / EVM-compatible blockchain  
- (Optional) Hardhat for deployment and testing  

---

## 📜 License
This project is licensed under the **MIT License**.


<img width="1544" height="752" alt="Screenshot 2025-10-28 114242" src="https://github.com/user-attachments/assets/b013cf03-b1bb-452e-b001-caeaf543a33f" />
