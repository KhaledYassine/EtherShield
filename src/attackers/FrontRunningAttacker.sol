// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

interface IOrderingTarget {
    function buy(uint256 quantity) external payable;
    function unitPrice() external view returns (uint256);
}

/// @notice Makes a lab purchase first, advancing the price before a later
/// buyer's transaction. The teaching contract has no sell function or profit path.
contract FrontRunningAttacker {
    function frontRun(address target, uint256 quantity) external payable {
        require(quantity > 0, "quantity must be positive");
        IOrderingTarget(target).buy{value: msg.value}(quantity);
    }
}
