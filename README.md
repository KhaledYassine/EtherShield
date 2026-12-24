# EtherShield

Ethereum smart-contract security lab for studying, reproducing and mitigating common Solidity vulnerabilities.

**Safety boundary:** run vulnerable contracts and exploit demonstrations only on a local Anvil chain using test accounts and fake ETH. Never deploy vulnerable examples to a public network or use real funds or production keys.

## Standard development environment

Each team member uses their **own Ubuntu 24.04 LTS environment or VM**. A shared VM is not required. The team must keep the toolchain and dependency versions consistent.

| Component | Project version |
|---|---|
| OS | Ubuntu 24.04 LTS |
| Solidity compiler | 0.8.24 |
| Foundry | Same stable release across the team |
| OpenZeppelin Contracts | 5.1.0 |
| Slither | Compatible current release |
| Python | Python 3 supplied by Ubuntu 24.04 |

Foundry's exact release can be checked with `forge --version`, `anvil --version` and `cast --version`. Share the output with the team if versions differ.

## Setup notes

See [docs/ENVIRONMENT.md](docs/ENVIRONMENT.md) for complete setup steps and [docs/TEAM_WORKFLOW.md](docs/TEAM_WORKFLOW.md) for branch rules.

## 1. Install system prerequisites

On Ubuntu 24.04:

```bash
sudo apt update
sudo apt install -y git curl build-essential python3 python3-venv python3-pip
```

Check Git and Python:

```bash
git --version
python3 --version
```

## 2. Install Foundry

Run:

```bash
curl -L https://foundry.paradigm.xyz | bash
source ~/.bashrc
foundryup
```

Verify the installation:

```bash
forge --version
anvil --version
cast --version
```

If the shell cannot find the commands, open a new terminal or run `source ~/.bashrc`.

## 3. Clone the project

```bash
git clone https://github.com/KhaledYassine/EtherShield.git
cd EtherShield
```

## 4. Install Solidity dependencies

Run from the repository root:

```bash
forge install OpenZeppelin/openzeppelin-contracts@v5.1.0
```

Build and run the existing tests:

```bash
forge build
forge test -vv
```

The compiler version is pinned in `foundry.toml`. Do not change the shared compiler, EVM or dependency configuration without coordinating with Person A.

## 5. Install Slither

Create an isolated Python environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install slither-analyzer solc-select
solc-select install 0.8.24
solc-select use 0.8.24
slither --version
```

Run Slither from the repository root:

```bash
slither . --filter-paths 'lib|test|script'
```

Slither is static analysis; it does not replace exploit tests, manual review or threat modeling. It can report false positives and miss business-logic vulnerabilities.

## 6. Use a local blockchain

Each developer can run their own local Anvil instance. In a separate terminal:

```bash
anvil
```

Anvil listens locally and provides test accounts funded with fake ETH. The default local chain ID is `31337`. No shared node or shared blockchain state is needed for normal development.

## 7. Team workflow

| Owner | Assignment |
|---|---|
| Person A | Shared environment/configuration and Reentrancy reference implementation |
| Person B | Access Control and `tx.origin` |
| Person C | Signature Replay and Front-running |
| Person D | Denial of Service and scanner integration |

Create your own feature branch from the latest `main`:

```bash
git switch main
git pull origin main
git switch -c feature/<your-assignment>
```

Use these branch names:

- Person A: `reentrancy`
- Person B: `access-control` and `tx-origin`
- Person C: `signature-replay` and `front-running`
- Person D: `dos` and `scanner`

Push only your feature branch:

```bash
git add .
git commit -m "feat: describe your change"
git push -u origin feature/<your-assignment>
```

Open a pull request targeting `main`. Do not push directly to `main`.

## 8. Required deliverables per vulnerability

Each assigned vulnerability must include:

1. Vulnerable contract under `src/vulnerable/`.
2. Exploit test under `test/exploits/` that passes by demonstrating the vulnerability.
3. Fixed contract under `src/fixed/`.
4. Regression test under `test/fixed/` proving the exploit is blocked.
5. A test proving legitimate functionality still works after the fix.
6. Audit documentation describing root cause, impact, exploit evidence, remediation and residual risk.

Add an attacker contract under `src/attackers/` when the scenario requires one.

Useful test commands:

```bash
forge build
forge test -vv
forge test --match-path 'test/exploits/*' -vvv
forge test --match-path 'test/fixed/*' -vvv
```

An exploit test is expected to **pass when it successfully reproduces the vulnerability**. A fixed regression test is expected to **pass when it proves the attack is blocked**. Report results only after running the tests.

## Repository layout

- `src/vulnerable/`: intentionally insecure training contracts
- `src/fixed/`: remediated contracts
- `src/attackers/`: local proof-of-concept attacker contracts
- `test/exploits/`: vulnerability demonstrations
- `test/fixed/`: remediation regression tests
- `test/fuzz/` and `test/invariants/`: fuzz and invariant tests
- `script/`: local scripts
- `audit/`: findings and analysis evidence
- `docs/`: project and team documentation
- `scanner/`: scanner integration

## Scope limitation

The project covers selected vulnerability classes and explicitly encoded scenarios. Passing its test suites does not prove arbitrary Solidity code is secure. Static analysis, dynamic tests and manual review provide complementary evidence.
