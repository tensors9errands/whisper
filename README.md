# WhisperChat

**Decentralized Private Messenger**

Decentralized messenger with FHE where messages remain encrypted even when processed on blockchain. Metadata is also protected.

## Overview

WhisperChat uses Zama FHEVM to keep all messages encrypted on-chain while still allowing for decentralized message delivery.

## Key Features

- Encrypted message sending
- Private group chats
- Confidential history storage
- Encrypted files and media
- Private voice messages
- Public decryption only for recipient

## Quick Start

```bash
npm install
npm run compile
npm run deploy
```

## Structure

```
WhisperChat/
├── messaging/
│   ├── ChatCore.sol
│   ├── MessageStorage.sol
│   └── GroupManager.sol
├── deploy/
├── test/
└── app/
```

## Contracts

- **ChatCore** - Main messenger contract
- **MessageStorage** - Encrypted message storage
- **GroupManager** - Group management

## Tech

- Zama FHEVM v0.9
- Hardhat
- React

---

MIT


