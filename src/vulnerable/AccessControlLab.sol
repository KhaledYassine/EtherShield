// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Deliberately vulnerable teaching example. Never use with real funds.
contract AccessControlLab {
    address public admin;
    address public treasury;

    constructor(address initialTreasury) {
        admin = msg.sender;
        treasury = initialTreasury;
    }

    function setAdmin(address newAdmin) external {
        // Vulnerability: no authorization check allows anyone to seize admin.
        require(newAdmin != address(0), "zero admin");
        admin = newAdmin;
    }

    function setTreasury(address newTreasury) external {
        require(msg.sender == admin, "not admin");
        require(newTreasury != address(0), "zero treasury");
        treasury = newTreasury;
    }
}
