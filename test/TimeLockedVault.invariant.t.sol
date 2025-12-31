// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/TimeLockedVault.sol";

contract TimeLockedVaultInvariant is Test {
    TimeLockedVault vault;

    address alice = address(0xA11CE);
    address bob   = address(0xB0B);

    function setUp() public {
        vault = new TimeLockedVault(7 days);

        vm.deal(alice, 100 ether);
        vm.deal(bob, 100 ether);

        // Foundry darf alle public/external Funktionen aufrufen
        targetContract(address(vault));
    }

    function invariant_totalBalanceCovered() public {
        uint256 total;
        total += vault.balances(alice);
        total += vault.balances(bob);

        assertLe(total, address(vault).balance);
    }
}
