# Reentrancy

## Vulnerability

The vulnerable vault sends Ether to the caller before reducing the caller's recorded balance. A contract receiving the Ether can call `withdraw` again while its original balance is still available, repeating the withdrawal against the vault's shared funds.

## Demonstration

`test/exploits/Reentrancy.t.sol` deposits 5 ETH for a victim, then has the attacker deposit 1 ETH and recursively withdraw 1 ETH. The test asserts that the vulnerable vault is drained and the attacker receives all 6 ETH.

## Remediation

The fixed vault reduces the caller's recorded balance before making the external call, following checks-effects-interactions. OpenZeppelin `ReentrancyGuard` also blocks nested calls to `withdraw`.

`test/fixed/Reentrancy.t.sol` checks that the attack leaves the victim's 5 ETH in the vault and that a normal deposit and withdrawal still work.

## Scope and residual risk

These contracts are local teaching examples. The regression test covers the demonstrated attack path; it is not a general security proof. Never deploy the vulnerable contract or use real assets in these scenarios.