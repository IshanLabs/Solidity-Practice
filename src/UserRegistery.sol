// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity 0.8.18;

contract UserRegistery {
    struct User {
        uint256 balance;
        bool active;
    }

    mapping(address => User) users;
    mapping(address => bool) isRegistered;
    address[] registeredUsers;

    function register() external {
        require(!isRegistered[msg.sender], "Already registered");
        isRegistered[msg.sender] = true;
        registeredUsers.push(msg.sender);
        users[msg.sender] = User(0, true);
    }

    function updateBalance(uint256 amount) external {
        require(isRegistered[msg.sender], "Not registered");
        require(users[msg.sender].active, "Inactive");
        users[msg.sender].balance += amount;
    }

    function deactivate() external {
        require(isRegistered[msg.sender], "Not registered");
        require(users[msg.sender].active, "Already inactive");
        users[msg.sender].active = false;
    }

    function getUserInfo(address account) external view returns (uint256, bool){
        return (users[account].balance,users[account].active);
    }

    function totalUsers() external view returns (uint256){
        return registeredUsers.length;
    }

    function addressByIndex(uint256 index) external view returns(address){
        return registeredUsers[index];
    }
}