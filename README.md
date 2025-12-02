# abcoin

A simple fungible token (SIP-010) smart contract written in Clarity for the Stacks blockchain.

## Overview

**abcoin** is a basic fungible token called ABC with the following features:

- **Token Name:** abcoin
- **Token Symbol:** ABC
- **Decimals:** 6
- **Total Supply:** 1,000,000 ABC (1,000,000,000,000 micro-units)
- **Standard:** SIP-010 compliant fungible token

The token has a fixed supply that is minted to the contract owner upon initialization.

## Project Structure

```
abcoin/
├── contracts/
│   └── abcoin.clar          # Main token contract
├── tests/
│   └── abcoin.test.ts       # TypeScript unit tests
├── settings/
│   ├── Devnet.toml          # Devnet configuration
│   ├── Mainnet.toml         # Mainnet configuration
│   └── Testnet.toml         # Testnet configuration
├── Clarinet.toml            # Clarinet project configuration
├── package.json             # Node.js dependencies
└── README.md                # This file
```

## Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet/installation) (v3.10.0 or higher)
- [Node.js](https://nodejs.org/) (for running TypeScript tests)

## Setup

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd abcoin
   ```

2. Install Node.js dependencies for testing:
   ```bash
   npm install
   ```

## Contract Functions

### Public Functions

#### `initialize`
One-time initialization function that mints the total supply to the contract owner.
- **Access:** Only callable by the contract deployer
- **Returns:** `(ok true)` on success, error otherwise

#### `transfer`
Transfer tokens from the sender to a recipient.
- **Parameters:**
  - `amount` (uint): Amount to transfer (in micro-units)
  - `sender` (principal): Sender address (must be tx-sender)
  - `recipient` (principal): Recipient address
- **Returns:** `(ok true)` on success, error otherwise

### Read-Only Functions

#### `get-name`
Returns the token name.
- **Returns:** `(some "abcoin")`

#### `get-symbol`
Returns the token symbol.
- **Returns:** `(some "ABC")`

#### `get-decimals`
Returns the number of decimals.
- **Returns:** `(ok u6)`

#### `get-total-supply`
Returns the total token supply.
- **Returns:** `(ok <supply>)`

#### `get-balance`
Returns the balance of a given principal.
- **Parameters:**
  - `owner` (principal): Address to check
- **Returns:** `(ok <balance>)`

## Usage

### Check Contract Syntax

```bash
clarinet check
```

This validates the Clarity contracts for syntax errors.

### Run Tests

```bash
npm test
```

This runs the TypeScript unit tests using Vitest.

### Start Local Console

```bash
clarinet console
```

Interact with the contract in a REPL environment.

### Deploy Locally

```bash
clarinet integrate
```

Deploy and test the contract in a local devnet environment.

## Example Interactions

Using the Clarinet console:

```clarity
;; Initialize the token (mint supply to contract owner)
(contract-call? .abcoin initialize)

;; Check the balance of the contract owner
(contract-call? .abcoin get-balance tx-sender)

;; Transfer 1000 ABC (1000000000 micro-units) to another address
(contract-call? .abcoin transfer u1000000000 tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)

;; Get total supply
(contract-call? .abcoin get-total-supply)
```

## Error Codes

- `u100` - ERR-NOT-AUTHORIZED: Caller is not authorized to perform this action
- `u101` - ERR-INSUFFICIENT-BALANCE: Insufficient balance for transfer
- `u102` - Contract already initialized

## License

See the LICENSE file for details.

## Resources

- [Clarity Language Reference](https://docs.stacks.co/clarity/overview)
- [SIP-010 Fungible Token Standard](https://github.com/stacksgov/sips/blob/main/sips/sip-010/sip-010-fungible-token-standard.md)
- [Clarinet Documentation](https://docs.hiro.so/clarinet)
- [Stacks Documentation](https://docs.stacks.co/)
