# EtherShield

Ethereum smart-contract security lab. All vulnerable contracts and exploits are for a local Anvil chain with fake accounts only. Never deploy vulnerable contracts to a public network or use real funds.

## Stack
- Solidity 0.8.24
- Foundry: Forge, Anvil and Cast
- OpenZeppelin Contracts 5.1.0
- Slither static analysis
- Python scanner orchestration (scanner/)

## Quick start on Ubuntu 24.04
Install Foundry:
    curl -L https://foundry.paradigm.xyz | bash
    source ~/.bashrc
    foundryup

Clone and install dependencies:
    git clone https://github.com/KhaledYassine/EtherShield.git
    cd EtherShield
    forge install foundry-rs/forge-std
    forge install OpenZeppelin/openzeppelin-contracts@v5.1.0
    forge build
    forge test -vv

Install Slither in a Python virtual environment:
    python3 -m venv .venv
    source .venv/bin/activate
    python -m pip install --upgrade pip
    python -m pip install slither-analyzer solc-select
    solc-select install 0.8.24
    solc-select use 0.8.24
    slither --version

Run a local chain in another terminal with: anvil

## Repository layout
- src/vulnerable/: intentionally insecure examples
- src/fixed/: remediated versions
- src/attackers/: local proof-of-concept attackers
- test/exploits/: tests that pass when the vulnerability is reproduced
- test/fixed/: regression tests proving the remediation
- test/fuzz/ and test/invariants/
- script/, audit/, docs/, scanner/

## Team ownership
- A: environment, shared configuration, Reentrancy reference implementation
- B: Access Control and tx.origin
- C: Signature Replay and Front-running
- D: Denial of Service and scanner integration

## Contribution rules
1. Work only on your assigned feature branch.
2. Do not edit shared compiler/dependency configuration without A's approval.
3. Each vulnerability needs vulnerable code, exploit test, fixed code and regression test.
4. An exploit test passes by proving the attack succeeds; a fixed regression test passes by proving the attack is blocked.
5. Include a finding in audit/REPORT.md only after evidence is reproducible.
6. Never commit private keys, real secrets or wallet credentials.

## Commands
- forge build
- forge test -vv
- forge test --match-path 'test/exploits/*' -vvv
- forge test --match-path 'test/fixed/*' -vvv
- slither . --filter-paths 'lib|test|script'

Passing these six test suites does not prove arbitrary Solidity code is secure. Slither can produce false positives and miss business-logic flaws. Dynamic tests cover only explicitly encoded scenarios.
