
// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract UserBalanceManager {
    mapping(address => uint256) private balances;
    mapping(address => bool) private registered;
    address[] private users;

    function deposit(uint256 amount) external {
        require(amount > 0, "Zero deposit");

        if (!registered[msg.sender]) {
            registered[msg.sender] = true;
            users.push(msg.sender);
        }

        balances[msg.sender] += amount;
    }

    function withdraw(uint256 amount) external {
        require(amount > 0, "Zero withdrawal");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;
    }

    function getBalance(address user) external view returns (uint256) {
        return balances[user];
    }

    function getUsers() external view returns (address[] memory) {
        return users;
    }

    function getUserCount() external view returns (uint256) {
        return users.length;
    }
}
