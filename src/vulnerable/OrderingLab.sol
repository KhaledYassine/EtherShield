// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Deliberately vulnerable teaching example. Never use with real funds.
contract OrderingLab {
    uint256 public unitPrice = 0.01 ether;
    uint256 public inventory = 100;
    mapping(address => uint256) public purchased;
    mapping(address => uint256) public refunds;

    function buy(uint256 quantity) external payable {
        require(quantity > 0 && quantity <= inventory, "invalid quantity");
        uint256 cost = quantity * unitPrice;
        require(msg.value >= cost, "insufficient payment");

        // Vulnerability: the buyer has no price ceiling, so earlier transactions can
        // move this purchase to a more expensive price before it executes.
        inventory -= quantity;
        purchased[msg.sender] += quantity;
        refunds[msg.sender] += msg.value - cost;
        unitPrice += 0.001 ether;
    }
}
