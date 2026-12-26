// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Corrected example credits recipients and lets them withdraw independently.
contract DoSLab {
    mapping(address => uint256) public credits;

    function addRecipient(address recipient) external payable {
        require(recipient != address(0), "zero recipient");
        require(msg.value > 0, "zero contribution");
        credits[recipient] += msg.value;
    }

    function withdraw() external {
        uint256 amount = credits[msg.sender];
        require(amount > 0, "nothing to withdraw");

        credits[msg.sender] = 0;
        (bool sent,) = payable(msg.sender).call{value: amount}("");
        require(sent, "transfer failed");
    }
}
