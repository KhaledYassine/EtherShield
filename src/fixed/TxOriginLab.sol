// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Corrected example authorizes the immediate caller.
contract TxOriginLab {
    address public owner;

    constructor() payable {
        owner = msg.sender;
    }

    function withdrawAll(address payable recipient) external {
        require(msg.sender == owner, "not owner");
        (bool sent,) = recipient.call{value: address(this).balance}("");
        require(sent, "transfer failed");
    }

    receive() external payable {}
}
