// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Deliberately vulnerable teaching example. Never use with real funds.
contract ReentrancyVault {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        require(msg.value > 0, "zero deposit");
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) external {
        require(amount > 0, "zero withdrawal");
        uint256 balance = balances[msg.sender];
        require(balance >= amount, "insufficient balance");

        // Vulnerability: the cached balance is written after control is handed to the caller.
        (bool sent,) = payable(msg.sender).call{value: amount}("");
        require(sent, "transfer failed");
        balances[msg.sender] = balance - amount;
    }
}
