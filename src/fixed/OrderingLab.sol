// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Corrected example lets the buyer set a maximum price before execution.
contract OrderingLab {
    uint256 public unitPrice = 0.01 ether;
    uint256 public inventory = 100;
    mapping(address => uint256) public purchased;
    mapping(address => uint256) public refunds;

    function buy(uint256 quantity, uint256 maxUnitPrice) external payable {
        require(quantity > 0 && quantity <= inventory, "invalid quantity");
        require(unitPrice <= maxUnitPrice, "price above limit");
        uint256 cost = quantity * unitPrice;
        require(msg.value >= cost, "insufficient payment");

        inventory -= quantity;
        purchased[msg.sender] += quantity;
        refunds[msg.sender] += msg.value - cost;
        unitPrice += 0.001 ether;
    }
}
