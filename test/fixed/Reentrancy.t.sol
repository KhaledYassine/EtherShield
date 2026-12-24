// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {EtherShieldTestBase} from "../utils/EtherShieldTestBase.sol";
import {ReentrancyVault} from "../../src/fixed/ReentrancyVault.sol";
import {ReentrancyAttacker, IReentrancyVault} from "../../src/attackers/ReentrancyAttacker.sol";

contract ReentrancyFixTest is EtherShieldTestBase {
    function testFixedVaultStopsReentry() public {
        vm.deal(address(this), 10 ether);
        ReentrancyVault vault = new ReentrancyVault();
        vault.deposit{value: 5 ether}();

        ReentrancyAttacker attacker = new ReentrancyAttacker();
        attacker.attack{value: 1 ether}(IReentrancyVault(address(vault)), 1 ether, 8);

        assertEq(address(vault).balance, 5 ether, "fixed vault should retain other deposits");
        assertEq(address(attacker).balance, 1 ether, "attacker should only withdraw its own deposit");
        assertEq(vault.balances(address(attacker)), 0, "attacker credit should be cleared");
    }

    function testLegitimateDepositsAndWithdrawalsStillWork() public {
        vm.deal(address(this), 10 ether);
        ReentrancyVault vault = new ReentrancyVault();
        vault.deposit{value: 5 ether}();
        vault.withdraw(2 ether);

        assertEq(address(vault).balance, 3 ether, "vault should retain remaining deposit");
        assertEq(vault.balances(address(this)), 3 ether, "remaining user credit should be correct");
    }
}