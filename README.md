# Hardhat Project - msg.sender Demo

This project demonstrates how `msg.sender` changes when contracts call each other.

## Setup

1. Install dependencies:
```bash
npm install
```

2. Run tests:
```bash
npx hardhat test
```

## Project Structure

- `contracts/Types.sol` - Contains TypeA and TypeB contracts that call each other
- `test/types.js` - Test file that demonstrates msg.sender behavior

## What This Demonstrates

The test shows how `msg.sender` changes as contracts make cross-contract calls:
- When an EOA (Externally Owned Account) calls a contract, `msg.sender` is the EOA address
- When Contract A calls Contract B, `msg.sender` in Contract B is Contract A's address
- This demonstrates the difference between the original caller and intermediate contract callers

