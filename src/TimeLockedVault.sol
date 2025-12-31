// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

contract TimeLockedVault {
    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);
    event LockPeriodUpdated(uint256 oldPeriod, uint256 newPeriod);

    //State
    mapping(address => uint256) public balances;
    mapping(address => uint256) public unlockTime;
    uint256 public lockPeriod;
    address public admin;

    //Constructor
    constructor(uint256 _lockPeriod) {
        admin = msg.sender;
        lockPeriod = _lockPeriod;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "NOT_ADMIN");
        _;
    }

    function setLockPeriod(uint256 newLockPeriod) external onlyAdmin {
        require(newLockPeriod > 0, "INVALID_LOCK_PERIOD");

        uint256 old = lockPeriod;
        lockPeriod = newLockPeriod;

        emit LockPeriodUpdated(old, newLockPeriod);
    }

    function deposit() external payable {
        require(msg.value > 0, "No_ETH_Sent");

        balances[msg.sender] += msg.value;
        unlockTime[msg.sender] = block.timestamp + lockPeriod;

        emit Deposited(msg.sender, msg.value);
    }

    function withdraw(uint256 amount) external {
        //CHECKS
        require(amount > 0, "INVALID_AMOUNT");
        require(balances[msg.sender] >= amount, "INSUFFICIENT_BALANCE");
        require(block.timestamp >= unlockTime[msg.sender], "LOCKED");

        //EFFECTS
        balances[msg.sender] -= amount;

        //INTERACTIONS
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "ETH_TRANSFER_FAILED");

        emit Withdrawn(msg.sender, amount);
    }
}
