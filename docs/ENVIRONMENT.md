# Development environment

Use Ubuntu 24.04 LTS or an Ubuntu 24.04 VM. Each teammate can use a separate machine; the shared requirements are the compiler and contract dependency versions.

## Install tools

```bash
sudo apt update
sudo apt install -y git curl build-essential python3 python3-venv python3-pip
curl -L https://foundry.paradigm.xyz | bash
source ~/.bashrc
foundryup --install v1.11.0
forge --version
anvil --version
cast --version
```

## Clone and install the pinned contract dependency

```bash
git clone https://github.com/KhaledYassine/EtherShield.git
cd EtherShield
forge install OpenZeppelin/openzeppelin-contracts@v5.1.0
forge build
forge test -vv
```

Solidity 0.8.24 and the OpenZeppelin remapping are configured in `foundry.toml`. This project currently uses OpenZeppelin Contracts; it does not require `forge-std` for its test helpers.

## Local environment values

Copy `.env.example` to `.env` only when a local deployment script needs those values. Use accounts and keys printed by your own local Anvil process. `.env` is ignored by Git. Never use Anvil's public development keys on a public network or with real assets.

Run `anvil` in a separate terminal for local deployment work. Vulnerable contracts and exploit demonstrations are for local tests only.