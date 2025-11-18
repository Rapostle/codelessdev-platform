// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

contract LiquidityLocker is ReentrancyGuard {
    
    struct Lock {
        address token;
        address owner;
        uint256 amount;
        uint256 lockTime;
        uint256 unlockTime;
        bool withdrawn;
    }
    
    mapping(uint256 => Lock) public locks;
    mapping(address => uint256[]) public userLocks;
    uint256 public lockCount;
    
    event TokensLocked(
        uint256 indexed lockId,
        address indexed token,
        address indexed owner,
        uint256 amount,
        uint256 unlockTime
    );
    
    event TokensWithdrawn(
        uint256 indexed lockId,
        address indexed token,
        address indexed owner,
        uint256 amount
    );
    
    function lockTokens(
        address token,
        uint256 amount,
        uint256 lockDuration
    ) external nonReentrant returns (uint256) {
        require(amount > 0, "Amount must be greater than 0");
        require(lockDuration > 0, "Lock duration must be greater than 0");
        
        IERC20 tokenContract = IERC20(token);
        require(
            tokenContract.transferFrom(msg.sender, address(this), amount),
            "Transfer failed"
        );
        
        uint256 lockId = lockCount++;
        uint256 unlockTime = block.timestamp + lockDuration;
        
        locks[lockId] = Lock({
            token: token,
            owner: msg.sender,
            amount: amount,
            lockTime: block.timestamp,
            unlockTime: unlockTime,
            withdrawn: false
        });
        
        userLocks[msg.sender].push(lockId);
        
        emit TokensLocked(lockId, token, msg.sender, amount, unlockTime);
        
        return lockId;
    }
    
    function withdrawTokens(uint256 lockId) external nonReentrant {
        Lock storage lock = locks[lockId];
        
        require(lock.owner == msg.sender, "Not the owner");
        require(!lock.withdrawn, "Already withdrawn");
        require(block.timestamp >= lock.unlockTime, "Lock period not expired");
        
        lock.withdrawn = true;
        
        IERC20 tokenContract = IERC20(lock.token);
        require(
            tokenContract.transfer(msg.sender, lock.amount),
            "Transfer failed"
        );
        
        emit TokensWithdrawn(lockId, lock.token, msg.sender, lock.amount);
    }
    
    function getLockInfo(uint256 lockId) external view returns (
        address token,
        address owner,
        uint256 amount,
        uint256 lockTime,
        uint256 unlockTime,
        bool withdrawn,
        uint256 timeRemaining
    ) {
        Lock memory lock = locks[lockId];
        uint256 remaining = 0;
        
        if (block.timestamp < lock.unlockTime) {
            remaining = lock.unlockTime - block.timestamp;
        }
        
        return (
            lock.token,
            lock.owner,
            lock.amount,
            lock.lockTime,
            lock.unlockTime,
            lock.withdrawn,
            remaining
        );
    }
    
    function getUserLocks(address user) external view returns (uint256[] memory) {
        return userLocks[user];
    }
    
    function getActiveLockCount(address user) external view returns (uint256) {
        uint256[] memory userLockIds = userLocks[user];
        uint256 count = 0;
        
        for (uint256 i = 0; i < userLockIds.length; i++) {
            if (!locks[userLockIds[i]].withdrawn) {
                count++;
            }
        }
        
        return count;
    }
}
