// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract StoragePractice {
    struct User {
        uint256 balance;
        bool registered;
    }
    mapping (address => User) public users;

    function register() external{
        users[msg.sender].registered = true;
        users[msg.sender].balance = 0;
    }

    function setBalance(uint256 amount) external{
        users[msg.sender].balance = amount;
    }

    function resetBalance() external{
        delete users[msg.sender].balance;
    }

    function resetUser() external{
        delete users[msg.sender];
    }

    function getUser() public view returns (User memory) {
        return users[msg.sender];
    }
}