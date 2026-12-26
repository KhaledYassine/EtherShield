// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Deliberately vulnerable teaching example. Never use with real funds.
contract TxOriginLab {
    address public owner;

    constructor() payable {
        owner = msg.sender;
    }

    function withdrawAll(address payable recipient) external {
        // Vulnerability: a malicious intermediary can make tx.origin still be the owner.
        require(tx.origin == owner, "not owner");
        (bool sent,) = recipient.call{value: address(this).balance}("");
        require(sent, "transfer failed");
    }

    receive() external payable {}
}
