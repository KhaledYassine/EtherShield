// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/// @notice Corrected example using checks-effects-interactions and a guard.
contract ReentrancyVault is ReentrancyGuard {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        require(msg.value > 0, "zero deposit");
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(amount > 0, "zero withdrawal");
        uint256 balance = balances[msg.sender];
        require(balance >= amount, "insufficient balance");

        balances[msg.sender] = balance - amount;
        (bool sent,) = payable(msg.sender).call{value: amount}("");
        require(sent, "transfer failed");
    }
}
