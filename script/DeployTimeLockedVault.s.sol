// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/TimeLockedVault.sol";

contract DeployTimeLockedVault is Script {
    function run() external {
        // Start broadcasting transactions
        vm.startBroadcast();

        // Deploy contract with lock period (z. B. 7 Tage)
        TimeLockedVault vault = new TimeLockedVault(7 days);

        // Stop broadcasting
        vm.stopBroadcast();
    }
}
