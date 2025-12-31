// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/TimeLockedVault.sol";

contract TimeLockedVaultTest is Test {
    TimeLockedVault vault;

    address alice = address(0xA11CE);
    address bob = address(0xB0B);

    function setUp() public {
        vault = new TimeLockedVault(7 days);

        vm.deal(alice, 10 ether);
        vm.deal(bob, 10 ether);
    }

    //Test Deposit
    function testDepositIncreasesBalance() public {
        //sei alice
        vm.prank(alice);
        //deposit in vault 1 eth
        vault.deposit{value: 1 ether}();

        //Mapping sagt alice hat 1ETH UND Contract besitzt 1ETH
        assertEq(vault.balances(alice), 1 ether);
        assertEq(address(vault).balance, 1 ether);
    }

    //Test Withdraw
    function testWithdrawAfterLock() public {
        //sei alice
        vm.prank(alice);
        //deposit in vault 1eth
        vault.deposit{value: 1 ether}();

        //setzt Zeit von jetzt + 7 tage
        vm.warp(block.timestamp + 7 days);

        //sei wieder alice
        vm.prank(alice);
        //hebe 1 eth von vault ab
        vault.withdraw(1 ether);

        //Mapping prüft ob alice 0 ETH hat UND ob Contract auch 0 ETH hat
        assertEq(vault.balances(alice), 0);
        assertEq(address(vault).balance, 0);
    }

    //Withdraw zu früh
    function testWithdrawBeforeUnlockReverts() public {
        vm.prank(alice);
        vault.deposit{value: 1 ether}();

        vm.prank(alice);
        vm.expectRevert("LOCKED");
        vault.withdraw(1 ether);
    }

    function testOnlyAdminCanSetLockPeriod() public {
        vm.prank(bob);
        vm.expectRevert("NOT_ADMIN");
        vault.setLockPeriod(1 days);
    }
}
