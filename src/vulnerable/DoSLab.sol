// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Deliberately vulnerable teaching example. Never use with real funds.
contract DoSLab {
    address[] public recipients;

    function addRecipient(address recipient) external payable {
        require(recipient != address(0), "zero recipient");
        recipients.push(recipient);
    }

    function distribute() external {
        uint256 share = address(this).balance / recipients.length;
        for (uint256 i = 0; i < recipients.length; i++) {
            // Vulnerability: one recipient that rejects Ether reverts the entire payout loop.
            (bool sent,) = payable(recipients[i]).call{value: share}("");
            require(sent, "recipient blocked distribution");
        }
    }
}
